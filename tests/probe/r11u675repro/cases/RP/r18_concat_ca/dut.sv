module dut(input logic [31:0] d, output logic [63:0] o);
  localparam int unsigned Pad = 32;
  assign o = {d, {Pad{1'b1}}};
endmodule
