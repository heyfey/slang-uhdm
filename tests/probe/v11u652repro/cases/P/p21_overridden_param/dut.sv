module wrap #(parameter int A = 5) (output logic [7:0] w);
  assign w = A[3:0] + 1;
endmodule
module dut (output logic [7:0] w);
  wrap #(.A(9)) u (.w(w));
endmodule
