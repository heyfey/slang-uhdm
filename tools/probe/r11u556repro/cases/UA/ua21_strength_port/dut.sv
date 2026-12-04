// a strength-declared non-ANSI port beside an imported $unit variable
int u1 = 1;
module top(o, p);
  output [3:0] o;
  output p;
  wire (strong1, weak0) [3:0] o = 4'd2;
  wire p;
  assign p = u1[0];
endmodule
