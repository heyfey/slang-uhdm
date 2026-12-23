module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W(33'd5)) u();
endmodule
