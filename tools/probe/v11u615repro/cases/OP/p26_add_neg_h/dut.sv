module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W(4'd5 + -4'sd1)) u();
endmodule
