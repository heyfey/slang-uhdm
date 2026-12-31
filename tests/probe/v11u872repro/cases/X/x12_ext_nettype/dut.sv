`default_nettype none
extern module m(input a);
module top;
  wire w;
  m i(.a(w));
endmodule
`default_nettype wire
