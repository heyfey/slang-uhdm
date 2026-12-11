module child (input logic [63:0] data_i, output logic [63:0] data_o);
  assign data_o = data_i;
endmodule
module top (input logic [7:0] i, input logic s, output logic [63:0] o [5], output logic [63:0] w);
  localparam int unsigned Pad = 56;
  child u0 (.data_i({64{1'b1}}), .data_o(o[0]));
  child u1 (.data_i({i, s ? {Pad{1'b0}} : {Pad{1'b1}}}), .data_o(o[1]));
  child u2 (.data_i({8{i}}), .data_o(o[2]));
  child u3 (.data_i({i, ~{Pad{1'b0}}}), .data_o(o[3]));
  child u4 (.data_i({i, {Pad{1'b0}}} | 64'd1), .data_o(o[4]));
  assign w = {i, {Pad{1'b0}}};
endmodule
