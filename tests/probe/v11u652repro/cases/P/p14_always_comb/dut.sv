module wrap (output logic [7:0] w);
  localparam int A = 5;
  always_comb w = A[3:0] + 1;
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
