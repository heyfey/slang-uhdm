module wrap #(parameter int B = 6) (output logic [7:0] w);
  localparam int A = 5;
  assign w = (A[3:0] + 1) * 2;
endmodule
module dut (output logic [7:0] w);
  wrap u (.w(w));
endmodule
