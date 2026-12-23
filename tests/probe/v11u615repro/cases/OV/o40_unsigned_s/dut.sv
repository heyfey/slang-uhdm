module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W($unsigned(4'sd3))) u();
endmodule
