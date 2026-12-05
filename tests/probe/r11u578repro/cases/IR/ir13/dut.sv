module sub #(parameter logic [0:7] P = 8'h1) (input logic [2:0] x, output logic [1:0] y);
  assign y = P[x + 2 -: 2];
endmodule
module dut (input logic [2:0] x, output logic [1:0] y, output logic [1:0] z);
  sub #(.P(8'h5a)) u (.x, .y);
  sub v (.x, .y(z));
endmodule
