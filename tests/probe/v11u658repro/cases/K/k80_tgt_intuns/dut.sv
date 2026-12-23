module leaf #(parameter int unsigned W = 1) ();
endmodule
module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  leaf #(.W(BLUE+2)) u_leaf ();
endmodule
