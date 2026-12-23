package rd;
  import eq::K1, eq::rec_t;
  localparam rec_t C = '{f: K1, h: eq::K2, g: 3};
endpackage
package eq;
  typedef enum {K0, K1, K2} st_e;
  typedef struct packed { st_e f; st_e h; int g; } rec_t;
  typedef struct packed { rec_t r; int z; } outer_t;
endpackage
module top(output int o);
  assign o = 0;
endmodule
