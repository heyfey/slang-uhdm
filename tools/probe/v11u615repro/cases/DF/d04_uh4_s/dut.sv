module child #(parameter W = 'h4) ();
endmodule
module top;
  child #(.W(4'd5)) u();
endmodule
