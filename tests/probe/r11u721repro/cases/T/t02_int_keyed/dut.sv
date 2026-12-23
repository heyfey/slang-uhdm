module dut (input logic i, output logic [31:0] y);
  localparam int TBI [2] = '{0: 5, 1: 6};
  assign y = TBI[i];
endmodule
