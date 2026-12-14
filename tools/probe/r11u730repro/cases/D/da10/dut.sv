package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:1] r_t;
  localparam r_t P = '{default: PARALLEL};
endpackage
module sub(output logic [3:0] o);
  import pack::*;
  assign o = P;
endmodule
module dut(output logic [3:0] o1, o2, o3);
  sub u1(.o(o1));
  sub u2(.o(o2));
  sub u3(.o(o3));
endmodule
