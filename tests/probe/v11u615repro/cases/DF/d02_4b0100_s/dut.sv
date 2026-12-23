module child #(parameter W = 4'b0100) ();
endmodule
module top;
  child #(.W(4'd5)) u();
endmodule
