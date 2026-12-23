module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W(4'd3 * 4'd3)) u();
endmodule
