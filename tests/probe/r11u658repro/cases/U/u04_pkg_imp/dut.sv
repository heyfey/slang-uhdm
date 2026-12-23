package p; typedef union packed {logic [3:0] a; logic [3:0] b;} u_t; endpackage
module dut;
  import p::*;
  u_t evt [3];
endmodule
