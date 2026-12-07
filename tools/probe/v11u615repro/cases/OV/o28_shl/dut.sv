module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W(3'd7 << 2)) u();
endmodule
