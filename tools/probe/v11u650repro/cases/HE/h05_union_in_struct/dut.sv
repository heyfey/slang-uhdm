package colors;
  typedef enum logic [1:0] { RED, GREEN, BLUE } hue_t;
endpackage
module dut (output logic [2:0] o);
  typedef union packed { logic [1:0] raw; colors::hue_t h; } hu_t;
  typedef struct packed { logic f; hu_t u; } pix_t;
  localparam pix_t PX = 3'b101;
  assign o = PX;
endmodule
