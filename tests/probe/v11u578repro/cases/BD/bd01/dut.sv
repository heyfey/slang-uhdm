module sub #(parameter [7:0] P = 8'h1) (input logic [2:0] x, output logic y);
  assign y = P[x];
endmodule
module dut (input logic [2:0] x, output logic y);
  sub #(.P(8'h5a)) u (.x, .y);
endmodule
