module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W(4'd5)) u[1:0]();
endmodule
