module top(c, y);
  input c;
  (* init = 0 *)
  output y;
  reg y;
  always @(posedge c) y <= ~y;
endmodule
