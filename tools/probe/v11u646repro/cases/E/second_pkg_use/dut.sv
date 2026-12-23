package p;
  typedef enum logic [1:0] {A, B, C} e_t;
  typedef e_t [0:2] arr_t;
endpackage
package q;
  import p::*;
  typedef struct packed { arr_t m; logic z; } s_t;
endpackage
module dut(input logic x, output logic y);
  assign y = x;
endmodule
