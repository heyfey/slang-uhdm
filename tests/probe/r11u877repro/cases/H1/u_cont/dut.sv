module top;
  logic a;
  wire b;
  sub u(.a(a));
  assign b = u.s;
endmodule
