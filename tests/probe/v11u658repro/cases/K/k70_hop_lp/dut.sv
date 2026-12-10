module leaf #(parameter int W = 1) ();
endmodule
module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  localparam int L = BLUE+2;
  leaf #(.W(L)) u_leaf ();
endmodule
