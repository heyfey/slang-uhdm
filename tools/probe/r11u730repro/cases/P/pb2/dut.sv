package q;
  parameter bit [1:0] S = 1;
endpackage
package pack;
  import q::*;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
  parameter s_t P = '{S, 2'd0};
endpackage
module dut(output logic [3:0] o);
  import pack::*;
  assign o = '0;
endmodule
