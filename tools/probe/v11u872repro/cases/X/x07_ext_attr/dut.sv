(* keep = 1 *)
extern module m(input a);
module top;
  m i(.a(1'b0));
endmodule
