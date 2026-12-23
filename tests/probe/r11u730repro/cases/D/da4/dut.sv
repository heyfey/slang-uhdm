package pack;
  typedef enum logic [1:0] { DISABLED, PARALLEL = 2'b01 } e_t;
  typedef e_t [0:1] r_t;
  typedef struct packed { r_t a; } s_t;
  localparam s_t P = '{a: '{default: PARALLEL}};
endpackage
module dut(output logic [3:0] o);
  import pack::*;
  assign o = '0;
endmodule
