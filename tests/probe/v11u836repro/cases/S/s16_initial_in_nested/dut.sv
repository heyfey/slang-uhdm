module top;
  logic a;
  module inner;
    (* k = "v" *) initial a = 1'b0;
  endmodule
  inner u();
endmodule
