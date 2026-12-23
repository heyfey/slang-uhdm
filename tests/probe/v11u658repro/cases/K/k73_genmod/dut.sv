module leaf #(parameter int W = 1) ();
endmodule
module mid ();
  typedef enum {RED, GREEN, BLUE} color_e;
  for (genvar i = 0; i < 3; i++) begin : g
    leaf #(.W(BLUE+2)) u_leaf ();
  end
endmodule
module dut;
  mid a ();
  mid b ();
endmodule
