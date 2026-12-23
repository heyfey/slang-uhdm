module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W(12'o17)) u();
endmodule
