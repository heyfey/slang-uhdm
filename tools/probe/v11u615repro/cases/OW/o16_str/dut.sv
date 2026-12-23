module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W("ab")) u();
endmodule
