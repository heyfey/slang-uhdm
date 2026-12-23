module wrap (output logic w);
  localparam int A = 5;
  assign w = &A[3:0];
endmodule
module dut (output logic w);
  wrap u (.w(w));
endmodule
