module leaf #(parameter int W = 1) ();
endmodule
module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  leaf #(.W((1 ? BLUE : RED)+1)) u_leaf ();
endmodule
