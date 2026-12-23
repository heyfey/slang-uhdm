package rd;
  localparam eq::rec_t C = '{f: eq::K1, g: 3};
endpackage
package eq;
  typedef enum {K0, K1} st_e;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
module sub #(parameter eq::rec_t Q = rd::C) (output int o);
  assign o = Q.g;
endmodule
module top(output int o);
  sub u(.o(o));
endmodule
