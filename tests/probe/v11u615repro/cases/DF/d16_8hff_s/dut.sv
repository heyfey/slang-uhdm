module child #(parameter W = 8'hFF) ();
endmodule
module top;
  child #(.W(4'd5)) u();
endmodule
