module child #(parameter W = 'b1) ();
endmodule
module top;
  child #(.W(5)) u();
endmodule
