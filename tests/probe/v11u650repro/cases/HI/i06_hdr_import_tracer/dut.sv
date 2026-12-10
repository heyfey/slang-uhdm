package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
package tracer;
  import colors::*;
  localparam hue_t T = RED;
endpackage
module dut import colors::*; (output logic [2:0] o);
  typedef struct packed { logic f; hue_t h; } pix_t;
  localparam pix_t PX = '{f: 1'b1, h: GREEN};
  assign o = PX;
endmodule
