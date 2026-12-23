
module dut;
  typedef union packed {logic [3:0] a; logic [3:0] b;} u_t;
  u_t evt [2] = '{8'h1, 8'h2};
endmodule
