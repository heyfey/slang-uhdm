module m(input a, input b);
endmodule
extern module m(input a);
module top;
  m i(.a(1'b0), .b(1'b0));
endmodule
