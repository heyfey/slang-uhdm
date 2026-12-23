class cfg;
  typedef enum {RED, GREEN, BLUE} color_e;
endclass
module leaf #(parameter int W = 1) ();
endmodule
module dut;
  leaf #(.W(cfg::BLUE+2)) u_leaf ();
endmodule
