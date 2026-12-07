package rp;
  localparam bit [1:0][2:0] TA = {3'b011, 3'b101};
  localparam bit [1:0][2:0] TB = {3'b001, 3'b100};
endpackage
module c import rp::*; #(parameter S = 0, parameter bit [1:0][2:0] M = (S == 0) ? TA : TB)(output logic [2:0] o);
  assign o = M[1];
endmodule
module top(output logic [2:0] o);
  c #(.S(1)) u(.o(o));
endmodule
