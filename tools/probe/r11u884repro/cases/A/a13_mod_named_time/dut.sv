`timescale 1ns/1ps
module sub (input realtime x);
endmodule
module top (input logic a);
  sub u [2] (.x(2ns));
endmodule
