module leaf #(parameter int W = 1) ();
endmodule
module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  if (1) begin : g
    leaf #(.W(BLUE+2)) u_leaf ();
  end
endmodule
