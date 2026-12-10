typedef enum {RED, GREEN, BLUE} color_e;
module leaf #(parameter int W = 1) ();
endmodule
module dut;
  leaf #(.W(BLUE+2)) u_leaf ();
endmodule
