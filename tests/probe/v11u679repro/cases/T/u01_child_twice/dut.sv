module ch #(parameter type T = logic)(output logic o);
  typedef T [1:0] t2_t;
  t2_t s;
endmodule
module dut(output logic o0, output logic o1);
  ch #(.T(logic [1:0])) c0(.o(o0));
  ch #(.T(logic [3:0])) c1(.o(o1));
endmodule
