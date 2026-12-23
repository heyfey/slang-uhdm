module child #(parameter W = 40'h1) ();
endmodule
module top;
  child #(.W(8'h15)) u();
endmodule
