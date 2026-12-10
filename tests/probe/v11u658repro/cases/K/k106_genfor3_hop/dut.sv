module leaf #(parameter int W = 1) ();
endmodule
module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  localparam int L = BLUE+'d2;
  for (genvar i = 0; i < 3; i++) begin : g
    leaf #(.W(L)) u_leaf ();
    leaf #(.W(BLUE+4'd1)) v_leaf ();
  end
endmodule
