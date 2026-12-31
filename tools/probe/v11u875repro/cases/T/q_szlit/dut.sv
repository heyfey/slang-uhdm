module top(input [10:0] v, input w, output [3:0] o);
  parameter P = 4'd8;
  buf g(o[0], P);
endmodule
