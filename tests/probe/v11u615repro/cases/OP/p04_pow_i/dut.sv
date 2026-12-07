module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W(4'd2 ** 4'd2)) u();
endmodule
