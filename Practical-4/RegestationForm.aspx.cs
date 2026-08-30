using System;
using System.Web.UI;

namespace Practical_4
{
    public partial class RegestationForm : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            ValidationSettings.UnobtrusiveValidationMode =
                UnobtrusiveValidationMode.None;
        }


        protected void Button1_Click(object sender, EventArgs e)
        {
            // Check validation
            if (!Page.IsValid)
            {
                return;
            }


            // Get Department
            string department = "";

            if (RadioButton1.Checked)
                department = RadioButton1.Text;

            else if (RadioButton2.Checked)
                department = RadioButton2.Text;

            else if (RadioButton3.Checked)
                department = RadioButton3.Text;

            else if (RadioButton4.Checked)
                department = RadioButton4.Text;


            // Get Gender
            string gender = "";

            if (RadioButton5.Checked)
                gender = RadioButton5.Text;

            else if (RadioButton6.Checked)
                gender = RadioButton6.Text;


            // Get Skills
            string skills = "";

            if (CheckBox1.Checked)
                skills += CheckBox1.Text + ", ";

            if (CheckBox2.Checked)
                skills += CheckBox2.Text + ", ";

            if (CheckBox3.Checked)
                skills += CheckBox3.Text + ", ";


            // Remove last comma
            if (skills.EndsWith(", "))
            {
                skills = skills.Substring(0, skills.Length - 2);
            }


            // Get Terms and Conditions
            string terms;

            if (CheckBox4.Checked)
                terms = "Yes";
            else
                terms = "No";


            // Display Registration Details
            Label11.Text =
                "Registration Successful!<br/><br/>" +
                "Full Name: " + TextBox1.Text + "<br/>" +
                "Email: " + TextBox2.Text + "<br/>" +
                "Contact No: " + TextBox3.Text + "<br/>" +
                "College: " + TextBox4.Text + "<br/>" +
                "Department: " + department + "<br/>" +
                "Event: " + DropDownList1.SelectedItem.Text + "<br/>" +
                "Gender: " + gender + "<br/>" +
                "Skills: " + skills + "<br/>" +
                "Address: " + TextBox5.Text + "<br/>" +
                "Terms Accepted: " + terms;
        }


        protected void LinkButton1_Click(object sender, EventArgs e)
        {

        }


        protected void Button2_Click(object sender, EventArgs e)
        {
            // Clear TextBoxes
            TextBox1.Text = "";
            TextBox2.Text = "";
            TextBox3.Text = "";
            TextBox4.Text = "";
            TextBox5.Text = "";


            // Reset DropDownList
            DropDownList1.SelectedIndex = 0;


            // Reset Department
            RadioButton1.Checked = false;
            RadioButton2.Checked = false;
            RadioButton3.Checked = false;
            RadioButton4.Checked = false;


            // Reset Gender
            RadioButton5.Checked = false;
            RadioButton6.Checked = false;


            // Reset Skills
            CheckBox1.Checked = false;
            CheckBox2.Checked = false;
            CheckBox3.Checked = false;


            // Reset Terms
            CheckBox4.Checked = false;


            // Clear Output
            Label11.Text = "";
        }


        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {

        }
    }
}