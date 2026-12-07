module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W(7 - 2)) u();
endmodule
