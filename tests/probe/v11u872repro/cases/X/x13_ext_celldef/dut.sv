`celldefine
extern module m(input a);
`endcelldefine
module top;
  m i(.a(1'b0));
endmodule
