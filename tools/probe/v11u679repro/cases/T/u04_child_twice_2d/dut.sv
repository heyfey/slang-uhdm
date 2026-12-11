module ch #(parameter type T = logic)(output logic o);
  typedef logic [3:0] n_t;
  typedef n_t [1:0][1:0] b22_t;
  b22_t s;
  T t;
endmodule
module dut(output logic o0, output logic o1);
  ch #(.T(logic [1:0])) c0(.o(o0));
  ch #(.T(logic [3:0])) c1(.o(o1));
endmodule
