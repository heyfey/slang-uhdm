package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
package shapes;
  typedef enum logic [1:0] { SQ, TRI } shp_t;
endpackage
package tracer;
  import colors::*;
endpackage
package tracer2;
  import shapes::*;
endpackage
module dut (output logic [4:0] o);
  typedef struct packed { logic f; colors::hue_t h; shapes::shp_t s; } pix_t;
  localparam pix_t PX = '{f: 1'b1, h: colors::GREEN, s: shapes::TRI};
  assign o = PX;
endmodule
