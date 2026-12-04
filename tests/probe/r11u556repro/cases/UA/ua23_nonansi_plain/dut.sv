// non-ANSI ports: one re-declared in the body, one declaration-only
int u1 = 1;
int a0 = 2;
module top(o, p);
  output o;
  output logic p;
  logic b;
  assign o = b ^ u1[0] ^ a0[0];
  assign p = 1'b0;
endmodule
