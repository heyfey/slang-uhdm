module leaf #(parameter type T = logic) ();
  T v;
endmodule
module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  leaf #(.T(logic [BLUE+2:0])) u_leaf ();
endmodule
