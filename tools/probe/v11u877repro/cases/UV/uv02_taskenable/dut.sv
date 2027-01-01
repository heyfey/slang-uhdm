module top(input logic a, output logic o1);
  sub u(.a(a));
  initial u.t;
  assign o1 = u.s;
endmodule
