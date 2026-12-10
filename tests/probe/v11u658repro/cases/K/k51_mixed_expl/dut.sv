module leaf #(parameter int W = 1) ();
endmodule
module dut;
  typedef enum {RED, GREEN=5, BLUE} color_e;
  leaf #(.W(GREEN+BLUE)) u_leaf ();
endmodule
