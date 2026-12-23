package p2;
  typedef enum {E0, E1, E2, E3} e_t;
  typedef struct packed { logic [7:0] b; int y; } t_t;
endpackage
package p1;
  function automatic int f(p2::t_t s [4]);
    return s[p2::E1].y;
  endfunction
endpackage
module top(input p2::t_t i [4], output int o);
  assign o = p1::f(i);
endmodule
