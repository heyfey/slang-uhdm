module top (output logic o);
  typedef logic [3:0][1:0] pr_t;
  parameter pr_t A = {8'h5A};
  parameter pr_t B = A;
  assign o = B[0][0];
endmodule
