module child #(parameter W = "s") ();
endmodule
module top;
  child #(.W(4'd5)) u();
endmodule
