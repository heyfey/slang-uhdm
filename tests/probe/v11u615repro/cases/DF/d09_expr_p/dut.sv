module child #(parameter W = 16*2) ();
endmodule
module top;
  child #(.W(5)) u();
endmodule
