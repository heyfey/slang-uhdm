module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W(4'd15 + 4'd1)) u();
endmodule
