package pack;
  typedef struct packed { logic [3:0] U; } s_t;
endpackage
module dut(output logic [3:0] o);
  import pack::*;
  localparam s_t P = '0;
  assign o = P;
endmodule
