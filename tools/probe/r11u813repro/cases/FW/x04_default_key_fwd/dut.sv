package a;
  localparam b::s_t P = '{default: b::E1};
endpackage
package b;
  typedef enum {E0, E1} e_t;
  typedef struct packed { e_t x; e_t y; } s_t;
endpackage
module top(output int o);
  assign o = 0;
endmodule
