module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W('x)) u();
endmodule
