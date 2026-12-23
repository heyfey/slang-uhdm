module child #(parameter W = '1) ();
endmodule
module top;
  child #(.W(5)) u();
endmodule
