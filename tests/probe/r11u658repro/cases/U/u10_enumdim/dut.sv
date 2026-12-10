package p; typedef enum logic [1:0] {E0, E1, E2, EC} e_t; typedef union packed {logic [3:0] a; logic [3:0] b;} u_t; endpackage
module dut;
  import p::*;
  u_t evt [EC];
endmodule
