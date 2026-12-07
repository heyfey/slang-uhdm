module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W(1.0e10)) u();
endmodule
