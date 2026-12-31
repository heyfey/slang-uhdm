module sub(a);
  output bit [1:0][3:0] a;
endmodule
module top;
  bit [1:0][3:0] a;
  sub u(.a(a));
endmodule
