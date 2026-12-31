module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  wire [P:0] n;
  assign n = v[8:0];
  assign o = n[3:0];
endmodule
