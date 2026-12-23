module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W($signed(4'hF))) u();
endmodule
