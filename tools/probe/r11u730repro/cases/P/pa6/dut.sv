package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL } e_t;
  typedef e_t [0:1] r_t;
  localparam r_t P = '{PARALLEL, DISABLED};
  localparam e_t U [2] = '{PARALLEL, DISABLED};
endpackage
module dut(output logic [3:0] o);
  import pack::*;
  assign o = P;
endmodule
