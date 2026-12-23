module child #(parameter W = '1) ();
endmodule
module top;
  child #(.W(4'd5)) u();
endmodule
