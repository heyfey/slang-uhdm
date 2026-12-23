package p;
  parameter int unsigned W = 33;
  parameter logic [W:0] R [2] = '{default: '0};
endpackage
module top #(parameter logic [p::W:0] P [2] = p::R) (input logic [1:0] x);
endmodule
