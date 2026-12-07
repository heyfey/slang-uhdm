module child #(parameter W = 4'h4) ();
  localparam L = W + 1;
endmodule
module top;
  child #(.W(6'd9)) u();
endmodule
