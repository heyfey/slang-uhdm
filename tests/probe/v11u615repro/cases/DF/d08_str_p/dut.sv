module child #(parameter W = "s") ();
endmodule
module top;
  child #(.W(5)) u();
endmodule
