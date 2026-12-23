package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
module dut (output logic [4:0] o);
  typedef struct packed { logic f; colors::hue_t [1:0] hs; } pix_t;
  localparam pix_t PX = '{f: 1'b1, hs: {colors::RED, colors::BLUE}};
  assign o = PX;
endmodule
