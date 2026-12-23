module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W(33'h1_0000_0000)) u();
endmodule
