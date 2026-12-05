module sub #(parameter [7:0] P = 8'h1, parameter int Q = 2) (input logic [2:0] x, output logic [1:0] y);
  assign y = P[Q +: 2];
endmodule
module dut (input logic [2:0] x, output logic [1:0] y);
  sub #(.P(8'h5a)) u (.x, .y);
endmodule
