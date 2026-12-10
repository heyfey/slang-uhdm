module leaf #(parameter int W = 1) ();
endmodule
module dut;
  typedef enum int unsigned {RED, GREEN, BLUE} color_e;
  leaf #(.W(BLUE+2)) u_leaf ();
endmodule
