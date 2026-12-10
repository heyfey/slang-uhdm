package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
package shapes;
  typedef struct packed { logic f; colors::hue_t h; } pix_t;
endpackage
module dut (output logic [3:0] o);
  typedef struct packed { logic g; shapes::pix_t px; } wrap_t;
  localparam wrap_t W = '{g: 1'b1, px: '{f: 1'b0, h: colors::BLUE}};
  assign o = W;
endmodule
