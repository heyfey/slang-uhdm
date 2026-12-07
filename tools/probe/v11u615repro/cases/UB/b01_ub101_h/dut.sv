module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W('b101)) u();
endmodule
