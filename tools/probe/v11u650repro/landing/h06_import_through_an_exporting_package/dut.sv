package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
package mid;
  import colors::*;
  export colors::*;
endpackage
package tracer;
  import mid::*;
endpackage
module dut (output logic [2:0] o);
  typedef struct packed { logic f; colors::hue_t h; } pix_t;
  localparam pix_t PX = '{f: 1'b1, h: colors::GREEN};
  assign o = PX;
endmodule
