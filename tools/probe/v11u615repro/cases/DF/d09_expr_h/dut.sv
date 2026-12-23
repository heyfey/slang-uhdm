module child #(parameter W = 16*2) ();
endmodule
module top;
  child #(.W(8'h15)) u();
endmodule
