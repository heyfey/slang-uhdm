package p;
  localparam int a = 128;
  localparam int b = ((a == 1) || (a == 0)) ? 1 : $clog2(a);
  localparam int c = b + 1;
endpackage
module top; endmodule
