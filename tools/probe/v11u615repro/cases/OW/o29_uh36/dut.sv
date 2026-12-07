module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W('hF_FFFF_FFFF)) u();
endmodule
