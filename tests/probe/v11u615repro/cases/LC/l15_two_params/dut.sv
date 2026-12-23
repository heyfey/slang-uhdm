module child #(parameter V = 4'h4, parameter W = 4'h4) ();
endmodule
module top;
  child #(.V(6'd9), .W('d3)) u();
endmodule
