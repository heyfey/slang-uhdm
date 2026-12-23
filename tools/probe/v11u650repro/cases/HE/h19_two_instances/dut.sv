package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
module sub #(parameter int K = 0) (output logic [2:0] o);
  typedef struct packed { logic f; colors::hue_t h; } pix_t;
  localparam pix_t PX = '{f: 1'b1, h: colors::GREEN};
  assign o = PX + K;
endmodule
module dut (output logic [2:0] o1, output logic [2:0] o2);
  sub #(.K(1)) a (.o(o1));
  sub #(.K(2)) b (.o(o2));
endmodule
