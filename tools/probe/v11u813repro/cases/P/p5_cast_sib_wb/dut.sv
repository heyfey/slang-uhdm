package rd;
  localparam eq::rec_t C = '{f: eq::K1, g: 3, u: unsigned'(2)};
endpackage
package eq;
  typedef enum int {K0, K1} st_e;
  typedef struct packed { st_e f; int g; int unsigned u; } rec_t;
endpackage
module top(output int o);
  assign o = 0;
endmodule
