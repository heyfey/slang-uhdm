module top(c, y);
  input c;
  (* k = "v" *)
  output y;
  integer y;
  always @(posedge c) y = 1;
endmodule
