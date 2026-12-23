package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
typedef struct packed { logic f; colors::hue_t h; } pix_t;
module sub #(parameter type T = pix_t, parameter T DEF = '0) (output T o);
  assign o = DEF;
endmodule
module dut (output logic [2:0] o);
  sub u (.o(o));
endmodule
