module leaf #(parameter int W = 1) ();
endmodule
module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  typedef color_e hue_e;
  leaf #(.W(BLUE+2)) u_leaf ();
endmodule
