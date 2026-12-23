module sub #(parameter int P = 90) (input logic [2:0] x, output logic [1:0] y);
  assign y = P[x +: 2];
endmodule
module dut (input logic [2:0] x, output logic [1:0] y);
  sub #(.P(8'h5a)) u (.x, .y);
endmodule
