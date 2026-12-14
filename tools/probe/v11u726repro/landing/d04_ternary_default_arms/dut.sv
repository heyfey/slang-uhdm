package rp;
  localparam bit [1:0][2:0][2:0] TA = { {3'b011, 3'b101, 3'b111}, {3'b100, 3'b010, 3'b000} };
  localparam bit [1:0][2:0][2:0] TB = { {3'b100, 3'b010, 3'b000}, {3'b011, 3'b101, 3'b111} };
  localparam bit [17:0] TL = 18'h155AA;
  localparam bit [1:0][2:0][2:0] TC = { TA[0], TB[0] };
endpackage
module arm import rp::*; #(
  parameter sel_p = 0,
  parameter bit [1:0][2:0][2:0] own_p = { {3'd7, 3'd6, 3'd5}, {3'd4, 3'd3, 3'd2} },
  parameter bit [1:0][2:0][2:0] imp_p = (sel_p == 0) ? TA : TB,
  parameter bit [1:0][2:0][2:0] qual_p = (sel_p == 0) ? rp::TA : rp::TB,
  parameter bit [1:0][2:0][2:0] ownarm_p = (sel_p == 0) ? own_p : TB,
  parameter bit [1:0][2:0][2:0] nest_p = (sel_p == 0) ? TA : (sel_p == 1) ? TB : TC,
  parameter bit [1:0][2:0][2:0] lit_p = (sel_p == 0) ? TL : TB,
  parameter bit [1:0][2:0][2:0] expr_p = (sel_p == 0) ? (TA ^ TB) : TB
) (output logic [17:0] o [7]);
  localparam bit [1:0][2:0][2:0] loc_lp = (sel_p == 0) ? TA : TB;
  assign o[0] = imp_p;
  assign o[1] = qual_p;
  assign o[2] = ownarm_p;
  assign o[3] = nest_p;
  assign o[4] = lit_p;
  assign o[5] = expr_p;
  assign o[6] = loc_lp;
endmodule
module top import rp::*; (output logic [17:0] o0 [7], o1 [7], o2 [7], o3 [7], o4 [7]);
  arm a0 (.o(o0));
  arm #(.sel_p(1)) a1 (.o(o1));
  arm #(.sel_p(2)) a2 (.o(o2));
  arm #(.sel_p(0), .own_p(TB)) a3 (.o(o3));
  arm #(.sel_p(1)) a4 (.o(o4));
endmodule
