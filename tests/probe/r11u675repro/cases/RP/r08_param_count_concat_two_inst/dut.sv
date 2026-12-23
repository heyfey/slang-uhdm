module dut(input logic [5:0] r, input logic [6:0] i, output logic [63:0] o, o2);
  localparam int unsigned Pad = 51;
  child u_c (.data_i({i, {Pad{1'b0}}, r}), .data_o(o));
  child u_d (.data_i({r, {Pad{1'b1}}, i}), .data_o(o2));
endmodule
module child(input logic [63:0] data_i, output logic [63:0] data_o);
  assign data_o = data_i;
endmodule
