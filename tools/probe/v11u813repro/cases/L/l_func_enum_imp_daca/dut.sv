package x;
  import eq::*;
endpackage
package rd;
  import eq::*;
  function automatic int fn(int x);
    return x + int'(K1);
  endfunction
endpackage
package eq;
  import rd::*;
  typedef enum {K0, K1} st_e;
  localparam int N = 4;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
module top(output int o);
  assign o = 0;
endmodule
