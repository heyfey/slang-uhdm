module child #(parameter W = $clog2(16)) ();
endmodule
module top;
  child #(.W(5)) u();
endmodule
