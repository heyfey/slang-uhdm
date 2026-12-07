module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W(-32'sd5)) u();
endmodule
