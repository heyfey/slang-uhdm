package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
module dut (output logic [2:0] o, output logic [2:0] o2);
  typedef struct packed { logic f; colors::hue_t h; } pix_t;
  localparam pix_t PX = '{f: 1'b1, h: colors::GREEN};
  pix_t v;
  assign v = PX;
  assign o = v;
  assign o2 = PX;
endmodule
