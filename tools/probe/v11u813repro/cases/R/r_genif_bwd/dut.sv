package eq;
  typedef enum {K0, K1} st_e;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
package rd;
  localparam eq::rec_t C = '{f: eq::K1, g: 3};
endpackage
module top(output int o);
  if (rd::C.g > 1) begin : g
    assign o = rd::C.g;
  end else begin : h
    assign o = 0;
  end
endmodule
