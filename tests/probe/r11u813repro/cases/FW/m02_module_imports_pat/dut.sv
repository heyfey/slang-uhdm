package a;
  localparam b::s_t P = '{x: b::E1, y: 1};
endpackage
package b;
  typedef enum {E0, E1} e_t;
  typedef struct packed { e_t x; int y; } s_t;
endpackage
module top import a::*; (output int o);
  assign o = P.y;
endmodule
