module child (input logic [63:0] data_i, output logic [63:0] data_o);
  assign data_o = data_i;
endmodule
module top (input logic [7:0] i, input logic [5:0] r, output logic [63:0] o [6]);
  localparam int unsigned Pad = 56;
  localparam int unsigned P2 = 25;
  child u0 (.data_i({{Pad{1'b0}}, i}), .data_o(o[0]));
  child u1 (.data_i({i, {Pad{1'b1}}}), .data_o(o[1]));
  child u2 (.data_i({i, {P2{1'b0}}, {P2{1'b1}}, r}), .data_o(o[2]));
  child u3 (.data_i({i, {r, {(Pad-6){1'b0}}}}), .data_o(o[3]));
  child u4 (.data_i({i, {28{2'b10}}}), .data_o(o[4]));
  child u5 ({{56{1'b0}}, i}, o[5]);
endmodule
