from datetime import datetime

import data
from flask import Flask, render_template,request,redirect,session,url_for
from flask_mysqldb import MySQL
from jinja2.nodes import For

app=Flask (__name__)

app.config['MYSQL_HOST'] = 'localhost'
app.config['MYSQL_USER'] = 'root'
app.config['MYSQL_PASSWORD'] = ''
app.config['MYSQL_DB'] = 'quiz_system'
app.secret_key = "exam_system_secret"

mysql = MySQL(app)


@app.route('/')
def index():
    return render_template('index.html')

@app.route('/about')
def about():
    return "About me"

@app.route('/contact',methods=['GET','POST'])
def contact():
    name = request.form['name']
    email = request.form['email']
    message = request.form['message']

    print("Name:",name)
    print("Email:",email)
    print("Message:",message)
    return "<script>alert('Message Send Successfully')</script>" + render_template('index.html')
    return render_template("contact.html")

#admin section
@app.route('/admin_login',methods=['GET','POST'])
def admin_login():
    if request.method == 'POST':
        details=request.form
        aemail=details['aemail']
        apassword=details['apassword']
        ssubmit = details.get('ssubmit')
        cur=mysql.connection.cursor()
        cur.execute("select * from tbl_admin_register where email=%s and password=%s",(aemail,apassword))
        data=cur.fetchone()
        if data:
            return redirect('/subject')
        else:
            render_template('admin_login.html')

    return render_template('admin_login.html')

@app.route('/admin_registration',methods=['GET','POST'])
def admin_registration():
    if request.method == 'POST':
        details=request.form
        suser=details['sname']
        semail=details['semail']
        snumber=details['snumber']
        saddress=details['saddress']
        spassword=details['spassword']
        ssubmit = details.get('ssubmit')
        cur=mysql.connection.cursor()
        cur.execute("insert into tbl_admin_register(admin_name,email,phone_number,address,password)values(%s,%s,%s,%s,%s)",(suser,semail,snumber,saddress,spassword))
        cur.connection.commit()
        cur.close()
        return "<script>alert('Admin Registration Added Successfully')</script>" + render_template('admin_login.html')
    return render_template('admin_registration.html')

@app.route('/admin_header')
def admin_header():
    return render_template('admin_header.html')

@app.route('/subject',methods=['GET','POST'])
def subject():
    if request.method == 'POST':
        details=request.form
        ssubject=details['ssubject']
        status=details['status']
        ssubmit = details.get('ssubmit')
        cur=mysql.connection.cursor()
        cur.execute("insert into tbl_add_subject(subject_name,subject_status)values(%s,%s)",(ssubject,status))
        cur.connection.commit()
        cur.close()
        return "<script>alert('Subject Added Successfully')</script>" + render_template('subject.html')
    return render_template('subject.html')

@app.route('/question', methods=['GET','POST'])
def question():

    cur = mysql.connection.cursor()

    # Fetch subjects for dropdown
    cur.execute("SELECT subject_name FROM tbl_add_subject")
    subjects = cur.fetchall()

    if request.method == 'POST':

        details = request.form

        Subject = details['Subject']
        snumber = details['snumber']
        squestion = details['squestion']
        sanswerA = details['sanswerA']
        sanswerB = details['sanswerB']
        sanswerC = details['sanswerC']
        sanswerD = details['sanswerD']
        scorrect = details['scorrect']

        cur.execute("""
        INSERT INTO tbl_add_question
        (subject_name,question_no,question,option_A,option_B,option_C,option_D,correct_answer)
        VALUES(%s,%s,%s,%s,%s,%s,%s,%s)
        """,(Subject,snumber,squestion,sanswerA,sanswerB,sanswerC,sanswerD,scorrect))

        mysql.connection.commit()

        return "<script>alert('Question Added Successfully')</script>" + render_template('question.html', subjects=subjects)

    return render_template('question.html', subjects=subjects)

@app.route('/admin_subject_list')
def admin_subject_list():
    cur=mysql.connection.cursor()
    cur.execute("select * from tbl_add_subject")
    data=cur.fetchall()
    return render_template('admin_subject_list.html',value=data)

@app.route('/subject_list')
def subject_list():
    cur=mysql.connection.cursor()
    cur.execute("select * from tbl_add_subject")
    data=cur.fetchall()
    return render_template('subject_list.html',value=data)

@app.route('/update_subject',methods=['GET','POST'])
def update_subject():
    if request.method == 'POST':
        details=request.form
        id=details['id']
        ssubject=details['ssubject']
        sstatus=details['sstatus']
        cur=mysql.connection.cursor()
        cur.execute("update tbl_add_subject set subject_name=%s,subject_status=%s  where id=%s",(ssubject,sstatus,id))
        cur.connection.commit()
        cur.close()
        return redirect('/admin_subject_list')

@app.route('/update_student_profile',methods=['GET','POST'])
def update_student_profile():
    if request.method == 'POST':
        details=request.form
        id=details['id']
        ssubject=details['ssubject']
        sstatus=details['sstatus']
        cur=mysql.connection.cursor()
        cur.execute("update tbl_add_subject set subject_name=%s,subject_status=%s  where id=%s",(ssubject,sstatus,id))
        cur.connection.commit()
        cur.close()
        return redirect('/admin_subject_list')


@app.route('/admin_student_list')
def admin_student_list():
    cur=mysql.connection.cursor()
    cur.execute("select * from tbl_user_register")
    data=cur.fetchall()
    return render_template('admin_student_list.html',value=data)

@app.route('/student_list')
def student_list():
    cur=mysql.connection.cursor()
    cur.execute("select * from tbl_user_register")
    data=cur.fetchall()
    return render_template('student_list.html',value=data)


@app.route('/update_student',methods=['GET','POST'])
def update_student():
    if request.method == 'POST':
        details=request.form
        id=details['id']
        sname=details['sname']
        semail=details['semail']
        snumber=details['snumber']
        saddress=details['saddress']
        spassword=details['spassword']
        gender=details['gender']
        sdepartment=details['sdepartment']
        sclass=details['sclass']
        sdob=details['sdob']
        cur=mysql.connection.cursor()
        cur.execute("update tbl_student_profile set user_name=%s,email=%s,phone_number=%s,address=%s,password=%s,gender=%s,department=%s,class=%s,DOB=%s where id=%s",(sname,semail,snumber,saddress,spassword,gender,sdepartment,sclass,sdob,id))
        cur.connection.commit()
        cur.close()
        return redirect('/admin_student_list')

@app.route('/admin_question_list')
def admin_question_list():
    cur=mysql.connection.cursor()
    cur.execute("select * from tbl_add_question")
    data=cur.fetchall()
    return render_template('admin_question_list.html',value=data)

@app.route('/question_list')
def question_list():
    cur=mysql.connection.cursor()
    cur.execute("select * from tbl_add_question")
    data=cur.fetchall()
    return render_template('question_list.html',value=data)

@app.route('/result_list')
def result_list():

    cur = mysql.connection.cursor()

    cur.execute("""
    SELECT u.user_name,u.seat_no,u.prn_no,
           r.subject_name,r.marks,r.total_questions,r.exam_date
    FROM tbl_exam_result r
    JOIN tbl_user_register u
    ON r.user_id = u.id
    ORDER BY r.exam_date DESC
    """)

    results = cur.fetchall()

    return render_template("result_list.html", results=results)




@app.route('/update_question_list',methods=['GET','POST'])
def update_question_list():
    if request.method == 'POST':
        details=request.form
        id=details['id']
        ssubject=details['ssubject']
        question_no=details['question_no']
        question=details['question']
        option_A=details['option_A']
        option_B=details['option_B']
        option_C=details['option_C']
        option_D=details['option_D']
        scorrect=details['scorrect']
        cur=mysql.connection.cursor()
        cur.execute("update tbl_add_question set subject_name=%s,question_no=%s,question=%s,option_A=%s,option_B=%s,option_C=%s,option_D=%s,correct_answer=%s where id=%s",(ssubject,question_no,question,option_A,option_B,option_C,option_D,scorrect,id))
        cur.connection.commit()
        cur.close()
        return redirect('/admin_question_list')


@app.route('/admin_feedback')
def admin_feedback():
    cur = mysql.connection.cursor()
    cur.execute("select * from tbl_feedback")
    data = cur.fetchall()
    return render_template('admin_feedback.html', value=data)


#user section

@app.route('/user_login', methods=['GET','POST'])
def user_login():
    if request.method == 'POST':
        details = request.form
        eemail = details['eemail']
        epassword = details['epassword']

        cur = mysql.connection.cursor()
        cur.execute("SELECT * FROM tbl_user_register WHERE email=%s AND password=%s",(eemail,epassword))
        data = cur.fetchone()

        if data:
            # Store user info in session
            session['user_id'] = data[0]
            session['user_name'] = data[1]
            session['user_email'] = data[2]
            session['user_contact'] = data[3]
            session['user_mother'] = data[4]
            session['address'] = data[5]
            session['password'] = data[6]
            session['gender'] = data[7]
            session['prn'] = data[8]
            session['seat'] = data[9]
            session['department'] = data[10]
            session['class'] = data[11]
            session['DOB'] = data[12]
            return redirect('/choose_subject')
        else:
            return render_template('user_login.html', msg="Invalid Email or Password")

    return render_template('user_login.html')


@app.route('/choose_subject', methods=['GET','POST'])
def choose_subject():

    if 'user_id' not in session:
        return redirect('/user_login')

    cur = mysql.connection.cursor()

    # Fetch subjects
    cur.execute("SELECT DISTINCT subject_name FROM tbl_add_subject")
    subjects = cur.fetchall()

    if request.method == "POST":

        subject = request.form['ssubject']

        # Check if user already completed exam
        cur.execute("""
        SELECT * FROM tbl_exam_result
        WHERE user_id=%s AND subject_name=%s
        """,(session['user_id'],subject))

        already = cur.fetchone()

        if already:
            return "<script>alert('You have already completed this subject exam');window.location='/choose_subject'</script>"

        session.pop('q_index', None)

        return redirect(url_for('view_question', subject=subject))

    return render_template("choose_subject.html", subjects=subjects)

@app.route('/view_question', methods=['GET','POST'])
def view_question():

    if 'user_id' not in session:
        return redirect('/user_login')

    cur = mysql.connection.cursor()

    subject = request.args.get("subject")

    cur.execute("SELECT * FROM tbl_add_question WHERE subject_name=%s ORDER BY question_no",(subject,))
    questions = cur.fetchall()

    if not questions:
        return "No Questions Available"

    if 'q_index' not in session:
        session['q_index'] = 0

    index = session['q_index']

    if request.method == "POST":

        user_answer = request.form.get("answer")
        qid = request.form.get("qid")

        if user_answer and qid:

            correct = questions[index][8]

            result = "Correct" if user_answer == correct else "Wrong"

            cur.execute("""
            INSERT INTO tbl_solve_question
            (user_id,subject_name,question_id,user_answer,correct_answer,result)
            VALUES(%s,%s,%s,%s,%s,%s)
            """,(
                session['user_id'],
                subject,
                qid,
                user_answer,
                correct,
                result
            ))

            mysql.connection.commit()

        if "next" in request.form:
            session['q_index'] += 1

        elif "prev" in request.form:
            session['q_index'] -= 1

        elif "submit" in request.form:

            cur.execute("""
            SELECT COUNT(*) FROM tbl_solve_question 
            WHERE user_id=%s AND subject_name=%s AND result='Correct'
            """,(session['user_id'],subject))

            score = cur.fetchone()[0]

            session.pop('q_index', None)

            total_questions = len(questions)

            cur.execute("""
            INSERT INTO tbl_exam_result
            (user_id,subject_name,marks,total_questions)
            VALUES(%s,%s,%s,%s)
            """, (
                session['user_id'],
                subject,
                score,
                total_questions
            ))

            mysql.connection.commit()

            session.pop('q_index', None)

            return redirect('/choose_subject')

    index = session['q_index']

    if index < 0:
        index = 0
    if index >= len(questions):
        index = len(questions)-1

    session['q_index'] = index

    question = questions[index]

    return render_template(
        "view_question.html",
        question=question,
        index=index+1,
        total=len(questions),
        subject=subject
    )

@app.route('/user_header_footer')
def user_header_footer():
    return render_template('user_header_footer.html')

from datetime import datetime

@app.route('/admin_result',methods=['GET','POST'])
def admin_result():
   return render_template('admin_result.html')

@app.route('/user_student_profile',methods=['GET','POST'])
def user_student_profile():
    if request.method == 'POST':
        details=request.form
        suser=details['suser']
        semail=details['semail']
        snumber=details['snumber']
        emother=details['emother']
        saddres=details['saddress']
        spassword=details['spassword']
        gender=details['gender']
        eprn=details['eprn']
        eseat=details['eseat']
        sdepartment=details['sdepartment']
        sclass=details['sclass']
        dob=details['dob']
        ssubmit = details.get('ssubmit')
        cur=mysql.connection.cursor()
        cur.connection.commit()
        cur.close()
        return redirect('/result')
    return render_template('user_student_profile.html')

@app.route('/user_register',methods=['GET','POST'])
def user_register():
    if request.method == 'POST':
        details=request.form
        euser=details['euser']
        eemail=details['eemail']
        enumber=details['enumber']
        emother=details['emother']
        eaddress=details['eaddress']
        epassword=details['epassword']
        gender=details['gender']
        eprn=details['eprn']
        eseat=details['eseat']
        Department=details['Department']
        Class=details['Class']
        dob=details['dob']
        ssubmit = details.get('ssubmit')
        cur=mysql.connection.cursor()
        cur.execute("insert into  tbl_user_register(user_name,email,phone_number,mother_name,address,password,gender,prn_no,seat_no,department,class,DOB)values(%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s,%s)",(euser,eemail,enumber,emother,eaddress,epassword,gender,eprn,eseat,Department,Class,dob))
        cur.connection.commit()
        cur.fetchall()
        return redirect('user_login')
    return render_template('user_register.html')

@app.route('/user_feedback',methods=['GET','POST'])
def user_feedback():
    if request.method == 'POST':
        details=request.form
        sstudent=details['sstudent']
        ssubject=details['ssubject']
        srating=details['srating']
        scomment=details['scomment']
        ssubmit=details.get('ssubmit')
        cur=mysql.connection.cursor()
        cur.execute("insert into tbl_feedback(student_name,subject_name,rating,comment)values(%s,%s,%s,%s)",(sstudent,ssubject,srating,scomment))
        cur.connection.commit()
        cur.close()
        return "<script>alert('Feedback Added Successfully')</script>" + render_template('user_feedback.html')
    return render_template('user_feedback.html')

@app.route('/delete_question',methods=['GET','POST'])
def delete_question():
    if request.method == 'POST':
        details=request.form
        id=details['id']
        cur=mysql.connection.cursor()
        cur.execute("delete from tbl_add_question where id=%s",(id,))
        mysql.connection.commit()
        cur.close()
    return redirect('admin_question_list')

@app.route('/delete_subject',methods=['GET','POST'])
def delete_subject():
    if request.method == 'POST':
        details = request.form
        id=details['id']
        cur=mysql.connection.cursor()
        cur.execute("delete from  tbl_add_subject where id=%s",(id,))
        mysql.connection.commit()
        cur.close()
    return redirect('admin_subject_list')

@app.route('/delete_student_profile',methods=['POST','GET'])
def delete_student_profile():
    if request.method == 'POST':
        details = request.form
        id=details['id']
        cur=mysql.connection.cursor()
        cur.execute("delete from tbl_user_register where id=%s",(id,))
        mysql.connection.commit()
        cur.close()
        return redirect('admin_student_list')

@app.route('/delete_feedback',methods=['GET','POST'])
def delete_feedback():
    if request.method == 'POST':
       details = request.form
       id=details['id']
       cur = mysql.connection.cursor()
       cur.execute("delete from tbl_feedback where id=%s",(id,))
       mysql.connection.commit()
       cur.close()
       return redirect('admin_feedback')


@app.route('/science')
def science():
  return render_template('science.html')

@app.route('/pharmacy')
def pharmacy():
  return render_template('pharmacy.html')

@app.route('/art')
def art():
  return render_template('art.html')

@app.route('/bcom')
def bcom():
  return render_template('bcom.html')

@app.route('/result')
def result():

    if 'user_id' not in session:
        return redirect('/user_login')

    cur = mysql.connection.cursor()

    cur.execute("""
    SELECT subject_name,marks,total_questions 
    FROM tbl_exam_result 
    WHERE user_id=%s
    """,(session['user_id'],))

    subjects = cur.fetchall()

    total_marks = 0
    total_questions = 0

    for s in subjects:
        total_marks += s[1]
        total_questions += s[2]

    percentage = (total_marks / total_questions) * 100

    if percentage >= 75:
        grade = "A"
    elif percentage >= 60:
        grade = "B"
    elif percentage >= 50:
        grade = "C"
    else:
        grade = "D"

    result = "Pass" if percentage >= 40 else "Fail"

    cur.execute("SELECT user_name,seat_no,prn_no FROM tbl_user_register WHERE id=%s",(session['user_id'],))
    student = cur.fetchone()

    current_date = datetime.now().strftime("%d-%m-%Y")
    current_time = datetime.now().strftime("%I:%M %p")

    return render_template(
        "result.html",
        student=student,
        subjects=subjects,
        total_marks=total_marks,
        total_questions=total_questions,
        percentage=round(percentage, 2),
        grade=grade,
        result=result,
        current_date=current_date,
        current_time=current_time
    )

if __name__ == '__main__':
    app.debug=True
    app.run()