module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W(-'sd5)) u();
endmodule
