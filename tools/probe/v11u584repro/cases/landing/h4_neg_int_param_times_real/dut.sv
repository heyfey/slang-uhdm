module dut (output logic [31:0] o);
  localparam int N = 3;
  localparam real P = -N * 1.0;
  assign o = 0;
endmodule
