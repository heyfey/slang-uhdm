module dut(output logic [3:0] y);
  localparam int W [2] = '{4, 8};
  localparam logic [15:0] V = 16'hABCD;
  localparam logic [3:0] X = V[W[0]-1:0];
  assign y = X;
endmodule
