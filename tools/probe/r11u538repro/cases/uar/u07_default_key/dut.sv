package p;
  parameter logic [7:0] A [3] = '{default: 8'h5a};
endpackage
module sub #(parameter logic [7:0] P [3] = p::A) (input logic [1:0] i, output logic [7:0] y);
  assign y = P[i];
endmodule
module dut #(parameter logic [7:0] Q [3] = p::A) (input logic [1:0] i, output logic [7:0] y);
  sub #(.P(Q)) u(.i(i), .y(y));
endmodule
