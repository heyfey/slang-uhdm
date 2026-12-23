module sub #(parameter [7:0] P = 8'h1) (input logic [2:0] x, output logic [1:0] y);
  assign y = P[x +: 2];
endmodule
module mid #(parameter [7:0] R = 8'h3) (input logic [2:0] x, output logic [1:0] y);
  sub #(.P(R)) s (.x, .y);
endmodule
module dut (input logic [2:0] x, output logic [1:0] y);
  mid #(.R(8'h5a)) u (.x, .y);
endmodule
