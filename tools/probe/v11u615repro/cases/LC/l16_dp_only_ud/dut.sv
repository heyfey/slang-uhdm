module child #(parameter W = 4'h4) ();
endmodule
module top;
  child u();
  defparam u.W = 'd9;
endmodule
