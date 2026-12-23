module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W(-'sd5)) u();
endmodule
