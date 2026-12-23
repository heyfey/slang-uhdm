package rd;
  localparam eq::st_e C = eq::K1;
endpackage
package eq;
  typedef enum {K0, K1} st_e;
endpackage
package z;
  import rd::*;
  localparam int Y = 1;
endpackage
module top(output int o);
  assign o = 0;
endmodule
