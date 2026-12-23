module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W($bits(logic [5:0]))) u();
endmodule
