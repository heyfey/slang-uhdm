package eq;
  typedef enum {K0, K1} st_e;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
package rd;
  localparam int Z = 1;
endpackage
module top(output int o);
  localparam eq::rec_t L = '{f: eq::K1, g: 3};
  assign o = L.g;
endmodule
