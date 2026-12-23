module child #(parameter W = 'd4) ();
endmodule
module top;
  child #(.W(5)) u();
endmodule
