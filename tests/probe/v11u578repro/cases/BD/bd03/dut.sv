module sub #(parameter [7:0] P = 8'h1) (input logic [2:0] x, output logic [3:0] y);
  assign y[1:0] = P[x +: 2];
  assign y[3:2] = 2'b0;
endmodule
module dut (input logic [2:0] x, output logic [3:0] y);
  sub #(.P(8'h5a)) u (.x, .y);
endmodule
