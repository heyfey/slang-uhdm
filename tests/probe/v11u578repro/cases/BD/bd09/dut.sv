module sub #(parameter [7:0] P = 8'h1) (input logic [2:0] x, output logic [1:0] y, output logic [1:0] z);
  assign y = P[x +: 2];
  assign z = P[1 +: 2];
endmodule
module dut (input logic [2:0] x, output logic [1:0] y, output logic [1:0] z);
  sub #(.P(8'h5a)) u (.x, .y, .z);
endmodule
