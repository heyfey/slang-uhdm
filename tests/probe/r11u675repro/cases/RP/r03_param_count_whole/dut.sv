module dut(output logic [63:0] o);
  localparam int unsigned Pad = 64;
  child u_c (.data_i({Pad{1'b0}}), .data_o(o));
endmodule
module child(input logic [63:0] data_i, output logic [63:0] data_o);
  assign data_o = data_i;
endmodule
