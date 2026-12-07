module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W(-4'sd3)) u();
endmodule
