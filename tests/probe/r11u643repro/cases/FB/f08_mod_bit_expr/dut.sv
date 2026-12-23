module dut (output logic y);
  localparam int N = 1;
  localparam bit L = (N == 2);
  assign y = L;
endmodule
