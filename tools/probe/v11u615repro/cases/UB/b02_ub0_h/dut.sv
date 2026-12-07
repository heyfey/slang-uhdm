module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W('b0)) u();
endmodule
