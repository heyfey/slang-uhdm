module child #(parameter W = {2'b01, 2'b00}) ();
endmodule
module top;
  child #(.W(8'h15)) u();
endmodule
