module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W(2 * 3)) u();
endmodule
