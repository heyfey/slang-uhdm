package rd;
  localparam eq::outer_t C = '{r: '{f: eq::K1, h: eq::K0, g: 3}, z: 4};
endpackage
package eq;
  typedef enum {K0, K1, K2} st_e;
  typedef struct packed { st_e f; st_e h; int g; } rec_t;
  typedef struct packed { rec_t r; int z; } outer_t;
endpackage
module top(output int o);
  assign o = 0;
endmodule
