module child #(parameter W = "s") ();
endmodule
module top;
  child #(.W(8'h15)) u();
endmodule
