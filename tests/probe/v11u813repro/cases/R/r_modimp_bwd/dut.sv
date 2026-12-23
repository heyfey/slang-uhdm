package eq;
  typedef enum {K0, K1} st_e;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
package rd;
  localparam eq::rec_t C = '{f: eq::K1, g: 3};
endpackage
module top(output int o);
  import rd::*;
  assign o = C.g;
endmodule
