module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W(1'b1 ? 'd5 : 'd6)) u();
endmodule
