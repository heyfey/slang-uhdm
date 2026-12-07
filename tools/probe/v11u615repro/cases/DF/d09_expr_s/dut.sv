module child #(parameter W = 16*2) ();
endmodule
module top;
  child #(.W(4'd5)) u();
endmodule
