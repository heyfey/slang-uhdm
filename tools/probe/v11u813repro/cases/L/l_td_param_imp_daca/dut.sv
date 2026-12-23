package x;
  import eq::*;
endpackage
package rd;
  import eq::*;
  typedef logic [N-1:0] w_t;
  localparam w_t C = '1;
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
