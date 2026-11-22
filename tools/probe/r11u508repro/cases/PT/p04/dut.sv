package p;
  localparam a = 128;
  localparam b = ((a == 1) || (a == 0)) ? 1 : $clog2(a);
endpackage
module top; endmodule
