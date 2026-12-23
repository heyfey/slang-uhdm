module leaf #(parameter int W = 1) ();
endmodule
module dut;
  typedef enum {RED, GREEN, BLUE=1+1} color_e;
  leaf #(.W(BLUE+2)) u_leaf ();
endmodule
