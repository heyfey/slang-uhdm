package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
module sub #(parameter type T = logic [2:0], parameter T DEF = '0) (output T o);
  assign o = DEF;
endmodule
module dut (output logic [2:0] o);
  typedef struct packed { logic f; colors::hue_t h; } pix_t;
  pix_t w;
  sub #(.T(pix_t)) u (.o(w));
  assign o = w;
endmodule
