module top(c, y);
  input c;
  (* k = "v" *)
  output [1:0] y;
  logic [1:0] y;
  always_ff @(posedge c) y <= y + 1;
endmodule
