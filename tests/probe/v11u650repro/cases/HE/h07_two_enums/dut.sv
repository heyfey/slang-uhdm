package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
package sizes;
  typedef enum logic { SMALL, LARGE } sz_t;
endpackage
module dut (output logic [3:0] o);
  typedef struct packed { logic f; colors::hue_t h; sizes::sz_t z; } pix_t;
  localparam pix_t PX = '{f: 1'b1, h: colors::GREEN, z: sizes::LARGE};
  assign o = PX;
endmodule
