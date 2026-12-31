extern module m(input a);
interface m;
endinterface
module top;
  m i(.a(1'b0));
endmodule
