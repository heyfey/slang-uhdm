package p2;
  typedef enum {E0, E1, E2, E3} e_t;
endpackage
package p1;
  task automatic t(input logic [7:0] w, output int r);
    r = w[p2::E2:0];
  endtask
endpackage
module top(input logic [7:0] i, output int o);
  always_comb p1::t(i, o);
endmodule
