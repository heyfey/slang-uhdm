module leaf #(parameter int W = 1) ();
endmodule
module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  for (genvar i = 0; i < 3; i++) begin : g
    leaf #(.W(BLUE+4'd2)) a ();
    leaf #(.W(BLUE+'d2)) b ();
    leaf #(.W(BLUE+'h3)) c ();
  end
endmodule
