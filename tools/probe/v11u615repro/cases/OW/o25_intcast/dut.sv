module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W(int'(3))) u();
endmodule
