module sub(a);
  input real a;
endmodule
module top;
  real a;
  sub u(.a(a));
endmodule
