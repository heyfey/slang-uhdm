package pack;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  parameter bit [1:0] S = 2'd1;
  parameter s_t P = '{2'd1, 2'd0};
endpackage
module dut import pack::*; (output logic [3:0] o);
  assign o = '0;
endmodule
