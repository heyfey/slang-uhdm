package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
package shapes;
  import colors::*;
  typedef struct packed { logic f; hue_t h; } pix_t;
endpackage
package tracer;
  import colors::*;
endpackage
module dut (output logic [2:0] o);
  localparam shapes::pix_t PX = '{f: 1'b1, h: colors::GREEN};
  assign o = PX;
endmodule
