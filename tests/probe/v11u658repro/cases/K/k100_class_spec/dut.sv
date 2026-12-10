class box #(parameter int W = 1);
  int v = W;
endclass
module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  box #(BLUE+2) h;
endmodule
