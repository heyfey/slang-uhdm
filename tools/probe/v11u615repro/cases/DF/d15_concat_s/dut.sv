module child #(parameter W = {2'b01, 2'b00}) ();
endmodule
module top;
  child #(.W(4'd5)) u();
endmodule
