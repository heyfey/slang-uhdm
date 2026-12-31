module top(input [10:0] v, input w, output [3:0] o);
  parameter logic [3:0] P = 8;
  assign o = P & 4'h1;
endmodule
