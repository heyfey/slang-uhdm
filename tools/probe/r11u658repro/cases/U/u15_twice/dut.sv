module sub;
  typedef union packed {logic [3:0] a; logic [3:0] b;} u_t;
  u_t evt [3];
endmodule
module dut;
  sub s1 ();
  sub s2 ();
endmodule
