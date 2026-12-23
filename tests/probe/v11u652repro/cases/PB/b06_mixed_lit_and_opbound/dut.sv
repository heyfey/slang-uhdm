module wrap #(parameter int W = 8) (output logic [7:0] w);
  localparam int A = 5;
  assign w = A[3:0] + A[W-1:4];
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
