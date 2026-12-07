module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W('b101)) u();
endmodule
