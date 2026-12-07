module child #(parameter W = 4'h4) ();
endmodule
module mid #(parameter W = 'h3) ();
  child #(.W(W)) c();
endmodule
module top;
  mid u();
endmodule
