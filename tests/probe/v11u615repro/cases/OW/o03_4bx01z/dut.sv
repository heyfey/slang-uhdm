module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W(4'bx01z)) u();
endmodule
