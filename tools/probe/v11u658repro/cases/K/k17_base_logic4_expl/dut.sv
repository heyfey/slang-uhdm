module leaf #(parameter int W = 1) ();
endmodule
module dut;
  typedef enum logic [3:0] {RED, GREEN, BLUE=4'd2} color_e;
  leaf #(.W(BLUE+2)) u_leaf ();
endmodule
