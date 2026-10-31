num_op = argument0;
op1 = argument1;
op2 = argument2;
op3 = argument3;
scr = argument4;
no_wrong = 1;
if ((100043).activo == 0 && (100042).activo == 0 && (100041).activo == 0)
{
    if (num_op == 1)
    {
        op[1] = op1;
    }
    if (num_op == 2)
    {
        op[1] = choose(op1, op2);
        if (op[1] == op1)
        {
            op[2] = op2;
        }
        else
        {
            op[2] = op1;
        }
    }
    if (num_op == 3)
    {
        op[1] = choose(op1, op2, op3);
        if (op[1] == op1)
        {
            op[2] = choose(op2, op3);
        }
        else if (op[1] == op2)
        {
            op[2] = choose(op1, op3);
        }
        else
        {
            op[2] = choose(op1, op2);
        }
        if ((op[1] == op1 && op[2] == op2) || (op[1] == op2 && op[2] == op1))
        {
            op[3] = op3;
        }
        else if ((op[1] == op3 && op[2] == op2) || (op[1] == op2 && op[2] == op3))
        {
            op[3] = op1;
        }
        else if ((op[1] == op3 && op[2] == op1) || (op[1] == op1 && op[2] == op3))
        {
            op[3] = op2;
        }
    }
}
if (num_op > 0)
{
    (100041).opcion = op[1];
    (100041).activo = 1;
    (100041).numero = "1";
    (100041).no_wrong = no_wrong;
    if (op[1] == op1)
    {
        (100041).script = "Op_1_" + scr;
    }
    else if (op[1] == op2)
    {
        (100041).script = "Op_2_" + scr;
    }
    else if (op[1] == op3)
    {
        (100041).script = "Op_3_" + scr;
    }
}
if (num_op > 1)
{
    (100042).opcion = op[2];
    (100042).activo = 1;
    (100042).numero = "2";
    (100042).scr = scr;
    (100042).no_wrong = no_wrong;
    if (op[2] == op1)
    {
        (100042).script = "Op_1_" + scr;
    }
    else if (op[2] == op2)
    {
        (100042).script = "Op_2_" + scr;
    }
    else if (op[2] == op3)
    {
        (100042).script = "Op_3_" + scr;
    }
}
if (num_op > 2)
{
    (100043).opcion = op[3];
    (100043).activo = 1;
    (100043).numero = "3";
    (100043).scr = scr;
    (100043).no_wrong = no_wrong;
    if (op[3] == op1)
    {
        (100043).script = "Op_1_" + scr;
    }
    else if (op[3] == op2)
    {
        (100043).script = "Op_2_" + scr;
    }
    else if (op[3] == op3)
    {
        (100043).script = "Op_3_" + scr;
    }
}
