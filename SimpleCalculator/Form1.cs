namespace SimpleCalculator;

public partial class Form1 : Form
{
    private double firstOperand = 0;
    private string currentOperator = "";
    private bool isNewInput = true;

    public Form1()
    {
        InitializeComponent();
    }

    private void DigitButton_Click(object sender, EventArgs e)
    {
        string digit = ((Button)sender).Text;

        if (isNewInput)
        {
            txtDisplay.Text = (digit == "00" || digit == ".") ? "0" : digit;
            isNewInput = false;
        }
        else
        {
            switch (digit)
            {
                case "00":
                    if (txtDisplay.Text != "0")
                        txtDisplay.Text += "00";
                    break;
                case ".":
                    if (!txtDisplay.Text.Contains("."))
                        txtDisplay.Text += ".";
                    break;
                default:
                    txtDisplay.Text = (txtDisplay.Text == "0") ? digit : txtDisplay.Text + digit;
                    break;
            }
        }
    }

    private void OperatorButton_Click(object sender, EventArgs e)
    {
        firstOperand = double.Parse(txtDisplay.Text);
        currentOperator = ((Button)sender).Text;
        isNewInput = true;
    }

    private void EqualButton_Click(object sender, EventArgs e)
    {
        if (currentOperator == "") return;

        double second = double.Parse(txtDisplay.Text);
        double result;

        switch (currentOperator)
        {
            case "+": result = firstOperand + second; break;
            case "-": result = firstOperand - second; break;
            case "*": result = firstOperand * second; break;
            case "/":
                if (second == 0) { txtDisplay.Text = "Error"; currentOperator = ""; isNewInput = true; return; }
                result = firstOperand / second;
                break;
            default: return;
        }

        txtDisplay.Text = (result % 1 == 0) ? ((long)result).ToString() : result.ToString();
        currentOperator = "";
        isNewInput = true;
    }

    private void ClearButton_Click(object sender, EventArgs e)
    {
        txtDisplay.Text = "0";
        firstOperand = 0;
        currentOperator = "";
        isNewInput = true;
    }
}
