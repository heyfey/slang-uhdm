module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W('b1x)) u();
endmodule
