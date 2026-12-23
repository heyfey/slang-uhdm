module dut (output logic [31:0] o);
  localparam int N = 3;
  localparam real R = N * 0.5;
  assign o = 0;
endmodule
