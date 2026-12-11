module child (input logic [63:0] data_i, output logic [63:0] data_o);
  assign data_o = data_i;
endmodule
module mid (input logic [7:0] i, output logic [63:0] o);
  localparam int unsigned Pad = 56;
  child u (.data_i({i, {Pad{1'b0}}}), .data_o(o));
endmodule
module top (input logic [7:0] i, output logic [63:0] o [3], output logic [63:0] p [2], output logic [63:0] q0, output logic [63:0] q1);
  localparam int unsigned Pad = 56;
  for (genvar k = 0; k < 3; k++) begin : g
    child u (.data_i({i, {Pad{1'b0}}}), .data_o(o[k]));
  end
  child a [2] (.data_i({i, {Pad{1'b1}}}), .data_o(p));
  mid m0 (.i(i), .o(q0));
  mid m1 (.i(~i), .o(q1));
endmodule
