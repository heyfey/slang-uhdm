module top(input [10:0] v, input w, output [3:0] o);
  typedef logic [3:0] t4;
  parameter t4 P = 8;
  assign o = P & 4'h1;
endmodule
