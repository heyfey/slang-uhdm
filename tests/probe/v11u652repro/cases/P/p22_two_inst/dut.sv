module wrap #(parameter int A = 5) (output logic [7:0] w);
  assign w = A[3:0] + 1;
endmodule
module dut (output logic [7:0] w1, w2);
  wrap #(.A(9)) u1 (.w(w1));
  wrap #(.A(3)) u2 (.w(w2));
endmodule
