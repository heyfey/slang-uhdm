module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W('b0)) u();
endmodule
