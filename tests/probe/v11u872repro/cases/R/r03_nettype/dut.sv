module a(input x);
endmodule
`default_nettype none
module a(input wire y);
endmodule
module top;
  wire w;
  a i(.x(w));
endmodule
`default_nettype wire
