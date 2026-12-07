module child #(parameter W = 4'b0100) ();
endmodule
module top;
  child #(.W(8'h15)) u();
endmodule
