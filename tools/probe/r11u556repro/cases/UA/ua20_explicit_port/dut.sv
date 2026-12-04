// an explicit non-ANSI port beside an imported $unit variable
int u1 = 1;
module top(.p(x));
  input x;
  logic b;
  initial $display(b, x, u1);
endmodule
