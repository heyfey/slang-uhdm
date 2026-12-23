package eq;
  typedef enum {K0, K1} st_e;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
package rd;
  localparam eq::rec_t C = '{f: eq::K1, g: 3};
endpackage
package rd2;
  import rd::*;
  localparam int Z = C.g;
endpackage
module top(output int o);
  assign o = 0;
endmodule
