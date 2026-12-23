module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  localparam int W = BLUE+2;
  logic [W-1:0] v;
endmodule
