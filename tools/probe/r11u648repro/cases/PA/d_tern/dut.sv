package rp;
  localparam bit [1:0][2:0] TA = {3'b011, 3'b101};
  localparam bit [1:0][2:0] TB = {3'b100, 3'b010};
endpackage
module c import rp::*; #(parameter sel = 0, parameter bit [1:0][2:0] P = (sel == 0) ? TA : TB) (output logic [2:0] o);
  assign o = P[1];
endmodule
module top import rp::*; (output logic [2:0] o);
  c #(.sel(1)) u (.o(o));
endmodule
