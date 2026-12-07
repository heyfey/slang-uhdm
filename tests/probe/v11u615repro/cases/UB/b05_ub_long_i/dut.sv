module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W('b1010_1010_1010)) u();
endmodule
