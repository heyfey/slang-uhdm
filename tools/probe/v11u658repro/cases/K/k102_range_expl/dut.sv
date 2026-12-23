module leaf #(parameter int W = 1) ();
endmodule
module dut;
  typedef enum {ITEM[3] = 5} item_e;
  leaf #(.W(ITEM2+2)) u_leaf ();
endmodule
