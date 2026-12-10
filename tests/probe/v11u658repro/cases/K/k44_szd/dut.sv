module leaf #(parameter int W = 1) ();
endmodule
module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  leaf #(.W(BLUE+4'd2)) u_leaf ();
endmodule
