// RESIDUE (r11u580) — a $unit-sized unpacked module LOCALPARAM `Q [W]`: golden binds the dim ref and keeps more structure; the parameter parent is outside unitPortDimBind580
localparam int W = 3;
module top(output logic p);
  localparam logic Q [W] = '{1'b1, 1'b0, 1'b1};
  assign p = Q[0];
endmodule
