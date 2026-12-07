module child #(parameter W = 'h4) ();
endmodule
module top;
  child #(.W(5)) u();
endmodule
