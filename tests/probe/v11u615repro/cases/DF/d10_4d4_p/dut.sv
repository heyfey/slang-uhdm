module child #(parameter W = 4'd4) ();
endmodule
module top;
  child #(.W(5)) u();
endmodule
