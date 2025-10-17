from django.http import HttpResponse
from django.shortcuts import render,redirect
from datetime import datetime
from twilio.rest import Client
from django.conf import settings
import random
import mysql.connector

con=mysql.connector.connect(host='localhost',user='root',password='',database='django')
cur=con.cursor()

def index(request):
    vemail = request.session.get("loguser", "")

    s=f"select pname,count(pname)from voting group by pname"
    cur.execute(s)
    votecount=[]
    for row in cur:
        d={"party":row[0],"vote":row[1]}
        votecount.append(d)
    print(votecount)
    vemail= request.session.get("loguser", "")
    cur.execute("SELECT pname, COUNT(*) as votes FROM voting GROUP BY pname")
    results = cur.fetchall()

    if request.GET.get('addparty'):
        p=request.GET.get('p')
        
        s=f"select * from party where pname='{p}'"
        cur.execute(s)
        if cur.fetchone():
            return render(request,"home.html",{"msg": "Party Already Exists","totalvote": votecount})
        
        s=f"insert into party(pname) values('{p}')"
        cur.execute(s)
        con.commit()
        return render(request,"home.html",{"msg": "Party Add Successfully","totalvote": votecount})
    
    if request.GET.get('removeparty'):
         cur.execute("SELECT pname, COUNT(*) as votes FROM voting GROUP BY pname")
         results = cur.fetchall()

         p = request.GET.get('p')
         s = f"select * from party where pname = '{p}'"
         cur.execute(s)
         if not cur.fetchone():
            return render(request,"home.html",{"msg":"Party Does Not Exist","totalvote": votecount})

        
         s = f"delete from party where pname = '{p}'"
         cur.execute(s)
         con.commit()
         return render(request, "home.html", {"msg": "Party Removed Successfully","totalvote": votecount})

    
    if request.GET.get('addvoter'):
        cur.execute("SELECT pname, COUNT(*) as votes FROM voting GROUP BY pname")
        results = cur.fetchall()

        vn = request.GET.get('n')
        ve = request.GET.get('e')
        num = request.GET.get('num')
        p = random.randint(1000, 9999)

        s=f"select * from voter where vemail='{ve}'"
        cur.execute(s)
        if cur.fetchone():
            return render(request,"home.html",{"msg":"Voter Already Exists","totalvote": votecount})

        
        s=f"insert into voter(vname,vemail,password,phone) values('{vn}','{ve}','{p}','{num}')"
        cur.execute(s)
        con.commit()
        return render(request,"home.html",{"msg":"Voter Add Successfully","totalvote": votecount})

    

    if request.GET.get('removevoter'):
        cur.execute("SELECT pname, COUNT(*) as votes FROM voting GROUP BY pname")
        results = cur.fetchall()
        vn = request.GET.get('n')
        ve = request.GET.get('e')
        s = f"select * from voter where vemail='{ve}' and vname='{vn}'"
        cur.execute(s)
        if not cur.fetchone():
            return render(request,"home.html",{"msg":"Voter Does Not Exist","totalvote": votecount})
        
        s = f"delete from voter where vemail='{ve}' and vname='{vn}'"
        cur.execute(s)
        con.commit()
        return render(request, "home.html", {"msg":"","totalvote": votecount})
    
    else:    
        return render(request,"home.html",{"msg":"","totalvote": votecount})


    
def about(request):
    return render(request,"about.html")

def login(request):
     if request.GET.get('submit'):
        vemail=request.GET.get('email')
        password=request.GET.get('p')
        q=f"select * from voter where vemail='{vemail}' and password='{password}'"
        cur.execute(q)
        row=cur.fetchall()
        x=len(row)
        if x>0:
            request.session["loguser"]=vemail
            return redirect(index)
        else:
          return render(request,"login.html",{"msg":"Invalid user name or password"})
            
     else:    
        return render(request,"login.html",{"msg":""})

def vote(request):
    if "loguser" not in request.session:
        return redirect("login/")

    vemail = request.session["loguser"]

    # Get all parties
    cur.execute("SELECT pname FROM party")
    parties = [row[0] for row in cur.fetchall()]

    # Check if user already voted
    cur.execute("SELECT * FROM voting WHERE vemail = %s", (vemail,))
    if cur.fetchone():
        return render(request, "vote.html", {
            "parties": parties,
            "msg": "You have already voted.",
        })

    if request.GET.get('vote'):
        p = request.GET.get('party')
        dt = datetime.now().strftime("%Y-%m-%d")

        # Insert vote into DB
        cur.execute("INSERT INTO voting (pname, vemail, date) VALUES (%s, %s, %s)", (p, vemail, dt))
        con.commit()

        # ✅ Fetch voter's phone number
        cur.execute("SELECT phone, vname FROM voter WHERE vemail = %s", (vemail,))
        voter_data = cur.fetchone()
        if voter_data:
            phone_number = voter_data[0]
            voter_name = voter_data[1]

            # ✅ Send SMS using Twilio
            try:
                client = Client(settings.TWILIO_ACCOUNT_SID, settings.TWILIO_AUTH_TOKEN)
                message = client.messages.create(
                    body=f"Hello {voter_name}, you have successfully cast your vote for '{p}' on {dt}. Thank you for voting!",
                    from_=settings.TWILIO_PHONE_NUMBER,
                    to=f"+91{phone_number}"  # assuming Indian numbers, adjust as needed
                )
                sms_status = "A confirmation SMS has been sent to your registered phone number."
            except Exception as e:
                print("SMS sending failed:", e)
                sms_status = "Vote recorded, but SMS could not be sent."

        else:
            sms_status = "Vote recorded, but phone number not found."

        # Return response
        return render(request, "vote.html", {
            "parties": parties,
            "msg": f"Your vote for '{p}' has been submitted successfully. {sms_status}",
            "vemail": vemail
        })

    return render(request, "vote.html", {"parties": parties, "msg": "", "vemail": vemail})

def lout(request):    
    if "loguser" in request.session:
        del request.session["loguser"]
    return redirect(index)