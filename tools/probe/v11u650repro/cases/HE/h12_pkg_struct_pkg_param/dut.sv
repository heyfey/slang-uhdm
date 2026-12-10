package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
package shapes;
  typedef struct packed { logic f; colors::hue_t h; } pix_t;
  localparam pix_t PX = '{f: 1'b1, h: colors::BLUE};
endpackage
module dut (output logic [2:0] o);
  assign o = shapes::PX;
endmodule
