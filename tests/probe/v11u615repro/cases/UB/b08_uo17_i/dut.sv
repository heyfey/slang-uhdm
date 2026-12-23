module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W('o17)) u();
endmodule
