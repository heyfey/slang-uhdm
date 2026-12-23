package rd;
  localparam eq::rec_t C = '{f: eq::K1, g: mid::M};
endpackage
package mid;
  localparam int M = eq::K1;
endpackage
package eq;
  typedef enum {K0, K1} st_e;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
module top(output int o);
  assign o = 0;
endmodule
