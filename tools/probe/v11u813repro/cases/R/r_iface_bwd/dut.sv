package eq;
  typedef enum {K0, K1} st_e;
  typedef struct packed { st_e f; int g; } rec_t;
endpackage
package rd;
  localparam eq::rec_t C = '{f: eq::K1, g: 3};
endpackage
interface ifc;
  eq::rec_t r = rd::C;
endinterface
module top(output int o);
  ifc i();
  assign o = i.r.g;
endmodule
