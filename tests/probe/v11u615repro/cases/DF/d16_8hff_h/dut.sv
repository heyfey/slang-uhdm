module child #(parameter W = 8'hFF) ();
endmodule
module top;
  child #(.W(8'h15)) u();
endmodule
