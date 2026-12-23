package p;
  parameter int MaxW = 57;
endpackage
module dut(input logic [5:0] r, input logic [6:0] i, output logic [63:0] o);
  localparam int unsigned Pad = p::MaxW - 6;
  child u_c (.data_i({i, {Pad{1'b0}}, r}), .data_o(o));
endmodule
module child(input logic [63:0] data_i, output logic [63:0] data_o);
  assign data_o = data_i;
endmodule
