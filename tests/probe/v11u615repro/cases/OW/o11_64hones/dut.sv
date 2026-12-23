module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W(64'hFFFF_FFFF_FFFF_FFFF)) u();
endmodule
