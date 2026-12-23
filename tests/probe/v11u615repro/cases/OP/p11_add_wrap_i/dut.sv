module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W(4'd15 + 4'd1)) u();
endmodule
