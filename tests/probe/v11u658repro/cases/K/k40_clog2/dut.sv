module leaf #(parameter int W = 1) ();
endmodule
module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  leaf #(.W($clog2(BLUE)+1)) u_leaf ();
endmodule
