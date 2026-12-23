package pack;
  typedef struct packed { logic [3:0] U; } s_t;
  localparam s_t D = '0;
endpackage
module dut(output logic [3:0] o);
  import pack::*;
  assign o = D;
endmodule
