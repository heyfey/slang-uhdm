module child #(parameter W = 4) ();
endmodule
module top;
  child #(.W('sh8000_0000)) u();
endmodule
