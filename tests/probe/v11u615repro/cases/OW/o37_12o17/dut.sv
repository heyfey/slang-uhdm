module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W(12'o17)) u();
endmodule
