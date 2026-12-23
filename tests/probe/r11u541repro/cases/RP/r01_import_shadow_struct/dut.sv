// rank 17 (rp32 riscv_isa_i_pkg): package b wildcard-imports a and declares its own typedef
// with the SAME name as a's struct typedef; b's struct member uses the local one.
package a;
  typedef struct packed { logic [1:0] x; logic [9:0] y; } t;
endpackage
package b;
  import a::*;
  typedef logic [11:0] t;
  typedef struct packed { t f; logic g; } u;
endpackage
module dut import b::*; (input logic [12:0] i, output logic [11:0] o);
  u v;
  assign v = i;
  assign o = v.f;
endmodule
