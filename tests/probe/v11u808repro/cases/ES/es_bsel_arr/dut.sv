package p2;
  typedef enum {E0, E1, E2, E3} e_t;
  typedef struct packed { logic [7:0] b; int y; } t_t;
endpackage
package p1;
  function automatic int f(int s [4]);
    return s[p2::E1];
  endfunction
endpackage
module top(input int i [4], output int o);
  assign o = p1::f(i);
endmodule
