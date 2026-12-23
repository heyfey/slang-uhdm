package rd;
  localparam mid::r2_t C = '{f: eq::K1, g: 3};
endpackage
package mid;
  typedef eq::rec_t r2_t;
endpackage
package eq;
  typedef enum {K0, K1} st_e;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
module top(output int o);
  assign o = 0;
endmodule
