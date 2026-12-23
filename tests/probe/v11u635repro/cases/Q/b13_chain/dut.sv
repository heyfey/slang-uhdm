package p1;
typedef logic [1:0] t;
endpackage
package p2;
typedef struct packed { p1::t [1:0] m; } s_t;
endpackage
package p3;
typedef struct packed { p2::s_t [1:0] k; } w_t;
endpackage
module top(output logic [7:0] o);
  p3::w_t s;
  assign o = s;
endmodule
