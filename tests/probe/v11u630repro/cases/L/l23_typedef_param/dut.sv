typedef logic [3:0] n_t;
module dut #(parameter n_t A = 3) (output logic [127:0] w);
  assign w = {A, 1'b0};
endmodule
