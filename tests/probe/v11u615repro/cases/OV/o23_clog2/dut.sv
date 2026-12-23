module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W($clog2(9))) u();
endmodule
