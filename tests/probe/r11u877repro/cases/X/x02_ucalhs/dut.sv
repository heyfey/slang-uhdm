module top;
  logic a;
  sub u(.a(a));
  assign u.s = a;
endmodule
