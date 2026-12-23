module dut(input logic [31:0] d, input logic [63:0] m, output logic [63:0] o);
  localparam int unsigned Pad = 32;
  child u_c (.data_i(m & {d, {Pad{1'b1}}}), .data_o(o));
endmodule
module child(input logic [63:0] data_i, output logic [63:0] data_o);
  assign data_o = data_i;
endmodule
