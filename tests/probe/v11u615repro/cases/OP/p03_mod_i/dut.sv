module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W(4'd7 % 4'd3)) u();
endmodule
