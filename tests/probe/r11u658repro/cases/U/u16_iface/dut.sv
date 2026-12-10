interface ifc;
  typedef union packed {logic [3:0] a; logic [3:0] b;} u_t;
  u_t evt [3];
endinterface
module dut;
  ifc i ();
endmodule
