package colors;
  typedef enum {RED, GREEN, BLUE} color_e;
  parameter int W = BLUE+2;
endpackage
module dut;
  import colors::*;
  logic [W-1:0] v;
endmodule
