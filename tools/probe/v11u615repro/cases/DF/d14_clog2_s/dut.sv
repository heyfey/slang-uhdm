module child #(parameter W = $clog2(16)) ();
endmodule
module top;
  child #(.W(4'd5)) u();
endmodule
