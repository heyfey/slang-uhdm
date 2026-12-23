package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
package shapes;
  typedef struct packed { logic f; colors::hue_t h; } pix_t;
endpackage
package consts;
  localparam shapes::pix_t PX = '{f: 1'b0, h: colors::GREEN};
endpackage
module dut (output logic [2:0] o);
  assign o = consts::PX;
endmodule
