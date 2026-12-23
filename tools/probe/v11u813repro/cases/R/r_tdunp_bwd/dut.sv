package eq;
  typedef enum {K0, K1} st_e;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
package rd;
  typedef struct { eq::st_e f = eq::K1; int g; } urec_t;
endpackage
module top(output int o);
  assign o = 0;
endmodule
