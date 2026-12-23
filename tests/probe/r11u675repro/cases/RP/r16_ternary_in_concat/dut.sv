module dut(input logic s, input logic [31:0] d, output logic [63:0] o);
  localparam int unsigned Pad = 32;
  child u_c (.data_i({s ? d : {Pad{1'b0}}, d}), .data_o(o));
endmodule
module child(input logic [63:0] data_i, output logic [63:0] data_o);
  assign data_o = data_i;
endmodule
