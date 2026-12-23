package colors;
  typedef enum {RED, GREEN, BLUE} color_e;
endpackage
module leaf #(parameter int W = 1) ();
endmodule
module dut;
  leaf #(.W(colors::BLUE+2)) u_leaf ();
endmodule
