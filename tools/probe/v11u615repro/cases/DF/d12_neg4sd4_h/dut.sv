module child #(parameter W = -4'sd4) ();
endmodule
module top;
  child #(.W(8'h15)) u();
endmodule
