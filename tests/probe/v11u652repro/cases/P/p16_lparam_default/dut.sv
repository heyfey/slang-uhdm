module wrap (output logic [7:0] w);
  localparam int A = 5;
  localparam int B = A[3:0] + 1;
  assign w = B;
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
