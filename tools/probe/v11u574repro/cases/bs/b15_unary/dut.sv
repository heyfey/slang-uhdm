module dut(input logic [15:0] v, output logic [7:0] y);
  localparam int W [2] = '{-4, 8};
  assign y = v[-W[0]+3:0];
endmodule
