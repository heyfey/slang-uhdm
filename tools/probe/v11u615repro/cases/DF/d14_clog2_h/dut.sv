module child #(parameter W = $clog2(16)) ();
endmodule
module top;
  child #(.W(8'h15)) u();
endmodule
