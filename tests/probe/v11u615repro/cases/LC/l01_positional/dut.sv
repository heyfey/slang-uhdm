module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(4'd5) u();
endmodule
