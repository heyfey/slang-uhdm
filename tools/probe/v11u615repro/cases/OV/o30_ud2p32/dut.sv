module child #(parameter W = 4'h4) ();
endmodule
module top;
  child #(.W('d4294967296)) u();
endmodule
