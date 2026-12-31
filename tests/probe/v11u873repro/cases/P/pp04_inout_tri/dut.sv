module sub(a);
  inout tri [3:0] a;
endmodule
module top;
  wire [3:0] a;
  sub u(.a(a));
endmodule
