module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W(80'h1_0000_0000_0000_0000_0005)) u();
endmodule
