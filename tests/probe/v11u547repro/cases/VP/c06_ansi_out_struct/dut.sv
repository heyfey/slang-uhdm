// varPortUnpackedIsArrayVar547: v11u547 attack VP/c06_ansi_out_struct
package pk;
  typedef struct packed { logic [1:0] a; logic [1:0] b; } s_t;
endpackage
module dut(input pk::s_t d, output var pk::s_t o [2]);
  assign o[0] = d;
  assign o[1] = ~d;
endmodule
