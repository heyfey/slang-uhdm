module top(input logic a);
  struct {
    logic x;
    logic z;
  } k [1:0];
  assign k[0].x = a;
endmodule
