namespace SimpleCalculator;

partial class Form1
{
    private System.ComponentModel.IContainer? components = null;

    private TextBox txtDisplay = null!;
    private TableLayoutPanel tableLayout = null!;

    private Button btn7 = null!, btn8 = null!, btn9 = null!, btnC = null!;
    private Button btn4 = null!, btn5 = null!, btn6 = null!, btnDiv = null!;
    private Button btn1 = null!, btn2 = null!, btn3 = null!, btnMul = null!;
    private Button btn0 = null!, btn00 = null!, btnDot = null!, btnSub = null!;
    private Button btnEq = null!, btnAdd = null!;

    protected override void Dispose(bool disposing)
    {
        if (disposing && components != null)
            components.Dispose();
        base.Dispose(disposing);
    }

    private void InitializeComponent()
    {
        txtDisplay = new TextBox();
        tableLayout = new TableLayoutPanel();

        btn7  = new Button(); btn8  = new Button(); btn9  = new Button(); btnC   = new Button();
        btn4  = new Button(); btn5  = new Button(); btn6  = new Button(); btnDiv = new Button();
        btn1  = new Button(); btn2  = new Button(); btn3  = new Button(); btnMul = new Button();
        btn0  = new Button(); btn00 = new Button(); btnDot = new Button(); btnSub = new Button();
        btnEq = new Button(); btnAdd = new Button();

        // ── Form ──────────────────────────────────────────────────────────────
        Text            = "Simple Calculator";
        Size            = new Size(295, 390);
        FormBorderStyle = FormBorderStyle.FixedSingle;
        MaximizeBox     = false;
        StartPosition   = FormStartPosition.CenterScreen;
        BackColor       = Color.FromArgb(173, 216, 230); // light blue background

        // ── Display TextBox ───────────────────────────────────────────────────
        txtDisplay.Text      = "0";
        txtDisplay.ReadOnly  = true;
        txtDisplay.TextAlign = HorizontalAlignment.Right;
        txtDisplay.Font      = new Font("Arial", 20, FontStyle.Bold);
        txtDisplay.Dock      = DockStyle.Fill;
        txtDisplay.BackColor = Color.White;
        txtDisplay.Margin    = new Padding(2);

        // ── TableLayoutPanel (6 rows × 4 cols) ────────────────────────────────
        tableLayout.Dock          = DockStyle.Fill;
        tableLayout.ColumnCount   = 4;
        tableLayout.RowCount      = 6;
        tableLayout.Padding       = new Padding(6);
        tableLayout.CellBorderStyle = TableLayoutPanelCellBorderStyle.None;

        for (int i = 0; i < 4; i++)
            tableLayout.ColumnStyles.Add(new ColumnStyle(SizeType.Percent, 25f));

        tableLayout.RowStyles.Add(new RowStyle(SizeType.Absolute, 52f));  // row 0: textbox
        for (int i = 1; i <= 5; i++)
            tableLayout.RowStyles.Add(new RowStyle(SizeType.Percent, 20f));

        // ── Helper ────────────────────────────────────────────────────────────
        void Btn(Button b, string label, Color bg, EventHandler handler)
        {
            b.Text      = label;
            b.BackColor = bg;
            b.Font      = new Font("Arial", 13, FontStyle.Bold);
            b.Dock      = DockStyle.Fill;
            b.FlatStyle = FlatStyle.Flat;
            b.FlatAppearance.BorderColor = Color.DarkGray;
            b.Margin    = new Padding(2);
            b.Click    += handler;
        }

        Color yellow = Color.Yellow;
        Color lime   = Color.Lime;
        Color red    = Color.Red;

        Btn(btn7,  "7",  yellow, DigitButton_Click);
        Btn(btn8,  "8",  yellow, DigitButton_Click);
        Btn(btn9,  "9",  yellow, DigitButton_Click);
        Btn(btnC,  "C",  red,    ClearButton_Click);

        Btn(btn4,   "4",  yellow, DigitButton_Click);
        Btn(btn5,   "5",  yellow, DigitButton_Click);
        Btn(btn6,   "6",  yellow, DigitButton_Click);
        Btn(btnDiv, "/",  yellow, OperatorButton_Click);

        Btn(btn1,   "1",  yellow, DigitButton_Click);
        Btn(btn2,   "2",  yellow, DigitButton_Click);
        Btn(btn3,   "3",  yellow, DigitButton_Click);
        Btn(btnMul, "*",  yellow, OperatorButton_Click);

        Btn(btn0,   "0",  yellow, DigitButton_Click);
        Btn(btn00,  "00", yellow, DigitButton_Click);
        Btn(btnDot, ".",  yellow, DigitButton_Click);
        Btn(btnSub, "-",  yellow, OperatorButton_Click);

        Btn(btnEq,  "=",  lime,   EqualButton_Click);
        Btn(btnAdd, "+",  yellow, OperatorButton_Click);

        // ── Add controls to grid ──────────────────────────────────────────────
        tableLayout.Controls.Add(txtDisplay, 0, 0); tableLayout.SetColumnSpan(txtDisplay, 4);

        // Row 1: 7  8  9  C
        tableLayout.Controls.Add(btn7,  0, 1);
        tableLayout.Controls.Add(btn8,  1, 1);
        tableLayout.Controls.Add(btn9,  2, 1);
        tableLayout.Controls.Add(btnC,  3, 1);

        // Row 2: 4  5  6  /
        tableLayout.Controls.Add(btn4,   0, 2);
        tableLayout.Controls.Add(btn5,   1, 2);
        tableLayout.Controls.Add(btn6,   2, 2);
        tableLayout.Controls.Add(btnDiv, 3, 2);

        // Row 3: 1  2  3  *
        tableLayout.Controls.Add(btn1,   0, 3);
        tableLayout.Controls.Add(btn2,   1, 3);
        tableLayout.Controls.Add(btn3,   2, 3);
        tableLayout.Controls.Add(btnMul, 3, 3);

        // Row 4: 0  00  .  -
        tableLayout.Controls.Add(btn0,   0, 4);
        tableLayout.Controls.Add(btn00,  1, 4);
        tableLayout.Controls.Add(btnDot, 2, 4);
        tableLayout.Controls.Add(btnSub, 3, 4);

        // Row 5: =  =  =  +   (= spans 3 columns)
        tableLayout.Controls.Add(btnEq,  0, 5); tableLayout.SetColumnSpan(btnEq, 3);
        tableLayout.Controls.Add(btnAdd, 3, 5);

        Controls.Add(tableLayout);
    }
}
