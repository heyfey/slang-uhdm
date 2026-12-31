extern module m(input a);
module m(input a, input b);
  wire w;
endmodule
module top;
  m i(.a(1'b0));
endmodule
