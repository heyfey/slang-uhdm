package rd;
  localparam eq::rec_t C = '{f: eq::K1, g: 3};
endpackage
package eq;
  typedef enum {K0, K1} st_e;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
module top(output int o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam eq::rec_t L = rd::C;
    assign o[i] = L.g + i;
  end
endmodule
