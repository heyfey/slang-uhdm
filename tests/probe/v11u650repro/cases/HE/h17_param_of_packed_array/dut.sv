package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
module dut (output logic [5:0] o);
  typedef struct packed { logic f; colors::hue_t h; } pix_t;
  localparam pix_t [1:0] PX = '{'{f: 1'b1, h: colors::GREEN}, '{f: 1'b0, h: colors::RED}};
  assign o = PX;
endmodule
