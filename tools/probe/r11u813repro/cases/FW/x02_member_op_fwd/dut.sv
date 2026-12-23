package a;
  localparam b::s_t P = '{x: b::e_t'(b::E1), y: 1};
endpackage
package b;
  typedef enum {E0, E1} e_t;
  typedef struct packed { e_t x; int y; } s_t;
endpackage
module top(output int o);
  assign o = 0;
endmodule
