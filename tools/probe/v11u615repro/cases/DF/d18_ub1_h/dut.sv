module child #(parameter W = 'b1) ();
endmodule
module top;
  child #(.W(8'h15)) u();
endmodule
