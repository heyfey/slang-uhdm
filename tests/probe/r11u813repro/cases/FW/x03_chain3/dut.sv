package a;
  localparam b::s_t P = '{x: c::E1, y: 1};
endpackage
package b;
  typedef struct packed { c::e_t x; int y; } s_t;
endpackage
package c;
  typedef enum {E0, E1} e_t;
endpackage
module top(output int o);
  assign o = 0;
endmodule
