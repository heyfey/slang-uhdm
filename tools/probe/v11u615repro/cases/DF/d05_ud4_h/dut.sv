module child #(parameter W = 'd4) ();
endmodule
module top;
  child #(.W(8'h15)) u();
endmodule
