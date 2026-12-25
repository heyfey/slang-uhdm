module top(c, y);
  input c;
  (* init = 0 *)
  output reg y;
  always @(posedge c) y <= ~y;
endmodule
