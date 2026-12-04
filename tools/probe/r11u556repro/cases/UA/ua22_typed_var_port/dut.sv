// a directionless variable ANSI port beside an imported $unit variable
int u1 = 1;
module top(input logic a, var logic v);
  logic b;
  assign b = a ^ u1[0];
endmodule
