using System;
using System.Collections.Generic;
using System.ComponentModel;
using System.Data;
using System.Drawing;
using System.Globalization;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using System.Windows.Forms;

namespace act_oop
{
    public partial class Form1: Form
    {
        public Form1()
        {
            InitializeComponent();
        }

        private void Form1_Load(object sender, EventArgs e)
        {

        }

        private void button1_Click(object sender, EventArgs e)
        {
            double a = Convert.ToDouble(textBox1.Text);
            double b = Convert.ToDouble(textBox2.Text);

            OOPs shapes = new OOPs();
            double result = shapes.calculate(a, b);
            textBox6.Text = result.ToString();
            listBox1.Items.Add("Calculation for Rectangle was" + "" + result.ToString());

            textBox1.Text = "";
            textBox2.Text = "";


        }

        private void button3_Click(object sender, EventArgs e)
        {
            double c = Convert.ToDouble(textBox5.Text);
            double d = Convert.ToDouble(textBox4.Text);

            OOPs shapes = new OOPs();
            double result = shapes.calculate(c, d);
            textBox6.Text = result.ToString();
            listBox1.Items.Add("Calculation for Triangle was" + "" + result.ToString());

            textBox4.Text = "";
            textBox5.Text = "";

        }

        private void button2_Click(object sender, EventArgs e)
        {
            double f = Convert.ToDouble(textBox3.Text);
            OOPs shapes = new OOPs();
            double result = shapes.calculate(f);

            textBox6.Text = result.ToString();
            listBox1.Items.Add("Calculation for Circle was" + "" + result.ToString());

            textBox3.Text = "";
        }
    }
}
