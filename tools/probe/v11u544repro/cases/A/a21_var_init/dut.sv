module dut #(parameter int P = 2) (output logic [7:0] o);
  logic [3:0][7:0] w = '{P, 8'd1, 8'd2, 8'd3};
  typedef int r_t [3];
  r_t r = '{P, 1, 2};
  assign o = w[1] + r[2];
endmodule
