module child #(parameter W = 8'hFF) ();
endmodule
module top;
  child #(.W(5)) u();
endmodule
