module child #(parameter W = 40'h1) ();
endmodule
module top;
  child #(.W(4'd5)) u();
endmodule
