module dut (output logic [7:0] w);
  localparam [3:0] G = 9;
  localparam [3:0] H = 6;
  assign w = {G, H};
endmodule
