module sub #(parameter [7:0] P = 8'h1) (input logic [2:0] x, output logic [1:0] y);
  wire [1:0] w = P[x +: 2];
  assign y = w;
endmodule
module dut (input logic [2:0] x, output logic [1:0] y);
  sub #(.P(8'h5a)) u (.x, .y);
endmodule
