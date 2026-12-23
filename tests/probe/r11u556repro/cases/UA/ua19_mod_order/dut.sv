// imports after a port-only non-ANSI port and an implicit net
int u1 = 1;
module sub(input a); endmodule
module top(o);
  output o;
  logic b;
  sub s(.a(imp));
  assign o = b ^ u1[0];
endmodule
