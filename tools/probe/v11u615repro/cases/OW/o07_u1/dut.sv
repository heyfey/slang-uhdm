module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W('1)) u();
endmodule
