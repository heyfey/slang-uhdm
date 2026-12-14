package pack;
  typedef struct packed { logic [31:0] a; logic [1:0] b; } s_t;
  localparam int S = 3;
  parameter s_t P = '{S, 2'd0};
endpackage
module dut(output logic [33:0] o);
  import pack::*;
  assign o = P;
endmodule
