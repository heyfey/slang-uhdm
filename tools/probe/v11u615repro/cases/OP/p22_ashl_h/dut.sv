module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W(4'sd1 <<< 2)) u();
endmodule
