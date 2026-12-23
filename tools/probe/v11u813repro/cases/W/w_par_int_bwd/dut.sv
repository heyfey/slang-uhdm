package eq;
  localparam int KP = 6;
  typedef enum int {K0, K1 = KP} st_e;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
package rd;
  localparam eq::rec_t C = '{f: eq::K1, g: 3};
endpackage
module top(output int o);
  assign o = 0;
endmodule
