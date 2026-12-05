module sub #(parameter [7:0] P = 8'h1) (input logic [2:0] x, output logic [1:0] y);
  localparam [7:0] L = P;
  assign y = L[x +: 2];
endmodule
module dut (input logic [2:0] x, output logic [1:0] y);
  sub #(.P(8'h5a)) u (.x, .y);
endmodule
