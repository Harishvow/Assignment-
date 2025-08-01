

from flask import Flask, request,render_template
from main import Teacher,Student


com=Flask(__name__)
@com.route('/login', methods=['POST'])
@com.route("/")
def role():
    return render_template("option.html")

@com.route('/teacher',methods=["GET","POST"])
def namey():
    if request.method=="POST":
        name=request.form.get("name")
        subject = request.form.get("subject")
        deadline = request.form.get("deadline")
        description = request.form.get("description")
        teach=Teacher(name,subject,deadline,description)
        teach.insert()
    return render_template("teacher.html")
@com.route('/student',methods=["GET","POST"])
def studen():
        stu=Student()
        data=stu.get_data()
        filter_data=[(row[3],row[4] )for row in data]


        return render_template("student.html",data=filter_data)




if __name__=="__main__":
    com.run(debug=True)