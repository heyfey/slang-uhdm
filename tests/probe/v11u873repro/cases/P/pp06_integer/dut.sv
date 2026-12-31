module sub(a);
  output integer a;
endmodule
module top;
  integer a;
  sub u(.a(a));
endmodule
