module leaf2 #(parameter int W = 1) ();
endmodule
module mid #(parameter int V = 1) ();
  leaf2 #(.W(V+1)) u2 ();
endmodule
module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  mid #(.V(BLUE+2)) u_mid ();
endmodule
