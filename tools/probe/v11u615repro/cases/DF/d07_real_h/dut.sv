module child #(parameter W = 1.5) ();
endmodule
module top;
  child #(.W(8'h15)) u();
endmodule
