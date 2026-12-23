module child #(parameter W = 4'h4) ();
endmodule
module mid #(parameter W = 4'h4) ();
  child #(.W(W + 1)) c();
endmodule
module top;
  mid #(.W(6'd9)) u();
endmodule
