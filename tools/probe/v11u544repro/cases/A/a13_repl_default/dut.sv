module dut #(parameter int P = 5) (output logic [3:0][7:0] w, v, u);
  assign w = '{4{8'h1}};
  assign v = '{default: P};
  assign u = '{0: P, 1: 2, default: 3};
endmodule
