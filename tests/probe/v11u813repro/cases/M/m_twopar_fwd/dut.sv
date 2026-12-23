package rd;
  localparam eq::rec_t C = '{f: eq::K1, h: eq::K2, g: 3};
  localparam eq::rec_t D = '{h: eq::K1, f: eq::K0, g: 4};
endpackage
package eq;
  typedef enum {K0, K1, K2} st_e;
  typedef struct packed { st_e f; st_e h; int g; } rec_t;
  typedef struct packed { rec_t r; int z; } outer_t;
endpackage
module top(output int o);
  assign o = 0;
endmodule
