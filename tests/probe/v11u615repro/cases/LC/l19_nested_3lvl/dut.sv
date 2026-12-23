module child #(parameter W = 4'h4) ();
endmodule
module mid2 #(parameter W = 4'h4) ();
  child #(.W(W)) c();
endmodule
module mid #(parameter W = 4'h4) ();
  mid2 #(.W(W)) m2();
endmodule
module top;
  mid #(.W(6'd9)) u();
endmodule
