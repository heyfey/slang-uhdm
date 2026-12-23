typedef logic [3:0] n_t;
module dut (input n_t [1:0][2:0] a, output logic o);
  assign o = a[0][1][0];
endmodule
