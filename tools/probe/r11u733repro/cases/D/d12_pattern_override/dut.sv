module sub #(parameter int W = 4) (output int q);
  typedef int t_t [W];
  localparam t_t P = '{default: 3};
  assign q = P[0];
endmodule
module dut (output int q0, q1);
  sub #(.W(2)) u0 (.q(q0));
  sub u1 (.q(q1));
endmodule
