module leaf #(parameter int W = 1) ();
endmodule
module dut;
  localparam TWO = 2;
  typedef enum {RED, GREEN, BLUE} color_e;
  leaf #(.W(BLUE+TWO)) u_leaf ();
endmodule
