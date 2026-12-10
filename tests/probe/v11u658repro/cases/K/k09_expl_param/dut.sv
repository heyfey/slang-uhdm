module leaf #(parameter int W = 1) ();
endmodule
module dut;
  localparam int TWO = 2;
  typedef enum {RED, GREEN, BLUE=TWO} color_e;
  leaf #(.W(BLUE+2)) u_leaf ();
endmodule
