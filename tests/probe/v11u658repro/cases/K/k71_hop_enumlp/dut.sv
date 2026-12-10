module leaf #(parameter int W = 1) ();
endmodule
module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  localparam L = BLUE;
  leaf #(.W(L+2)) u_leaf ();
endmodule
