package eq;
  typedef enum {K0, K1, K2} st_e;
  typedef struct packed { st_e f; st_e h; int g; } rec_t;
  typedef struct packed { rec_t r; int z; } outer_t;
endpackage
package rd;
  localparam eq::st_e [1:0] C = '{eq::K1, eq::K2};
endpackage
module top(output int o);
  assign o = 0;
endmodule
