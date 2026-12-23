package colors;
  typedef enum {RED, GREEN, BLUE} color_e;
endpackage
module leaf import colors::*; #(parameter int unsigned W = BLUE+2) ();
endmodule
module dut;
  leaf u_leaf ();
endmodule
