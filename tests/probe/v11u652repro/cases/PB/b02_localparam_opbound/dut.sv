module wrap (output logic [7:0] w);
  localparam int A = 5;
  localparam int L = 4;
  assign w = A[L-1:0] + 1;
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
