`timescale 1ns/1ps
module a(input x);
endmodule
`timescale 1us/1ns
module a(input y);
endmodule
module top;
  a i(.x(1'b0));
endmodule
