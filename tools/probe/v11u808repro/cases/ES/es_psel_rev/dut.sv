package p1;
  function automatic int f(logic [7:0] w);
    return w[p2::E2:0];
  endfunction
endpackage
package p2;
  typedef enum {E0, E1, E2, E3} e_t;
endpackage
module top(input logic [7:0] i, output int o);
  assign o = p1::f(i);
endmodule
