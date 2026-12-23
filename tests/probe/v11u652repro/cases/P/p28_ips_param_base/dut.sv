module wrap #(parameter int W = 4) (output logic [7:0] w);
  localparam int A = 5;
  assign w = A[W +: 4] + 1;
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
