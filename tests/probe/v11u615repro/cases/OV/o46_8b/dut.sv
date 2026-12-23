module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W(8'b1010_0101)) u();
endmodule
