package b;
  typedef enum logic [1:0] {E0, E1} e_t;
  typedef struct packed { e_t x; int y; } s_t;
endpackage
package a;
  localparam b::s_t P = '{x: b::E1, y: 1};
endpackage
module top(output int o);
  assign o = a::P.y;
endmodule
