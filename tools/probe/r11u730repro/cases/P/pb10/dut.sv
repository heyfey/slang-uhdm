package pack;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter S = 'h3;
  parameter s_t P = '{S, 4'h0};
endpackage
module dut(output logic [7:0] o);
  import pack::*;
  assign o = P;
endmodule
