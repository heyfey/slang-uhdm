module leaf #(parameter int W = 1) ();
endmodule
module dut;
  enum {RED, GREEN, BLUE} col;
  leaf #(.W(BLUE+2)) u_leaf ();
endmodule
