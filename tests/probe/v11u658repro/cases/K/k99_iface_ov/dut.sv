interface bus #(parameter int W = 1);
endinterface
module dut;
  typedef enum {RED, GREEN, BLUE} color_e;
  bus #(.W(BLUE+2)) b ();
endmodule
