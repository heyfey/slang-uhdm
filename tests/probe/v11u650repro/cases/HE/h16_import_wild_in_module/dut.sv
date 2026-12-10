package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
module dut (output logic [2:0] o);
  import colors::*;
  typedef struct packed { logic f; hue_t h; } pix_t;
  localparam pix_t PX = '{f: 1'b1, h: GREEN};
  assign o = PX;
endmodule
