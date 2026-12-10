package colors;
  typedef enum {RED, GREEN, BLUE} color_e;
endpackage
module leaf #(parameter int W = 1) ();
endmodule
module dut;
  import colors::*;
  if (1) begin : g
    leaf #(.W(colors::BLUE+'h2)) u_leaf ();
  end
endmodule
