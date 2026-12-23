package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
module dut (output logic [2:0] o);
  typedef struct packed { logic f; colors::hue_t h; } pix_t;
  function automatic pix_t mk();
    localparam pix_t PX = '{f: 1'b1, h: colors::GREEN};
    return PX;
  endfunction
  assign o = mk();
endmodule
