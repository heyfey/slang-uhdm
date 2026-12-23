package a;
  localparam b::o_t P = '{s: '{x: b::E1, y: 1}, z: 2};
endpackage
package b;
  typedef enum {E0, E1} e_t;
  typedef struct packed { e_t x; int y; } s_t;
  typedef struct packed { s_t s; int z; } o_t;
endpackage
module top(output int o);
  assign o = 0;
endmodule
