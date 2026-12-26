module top;
  struct {
    logic x;
    union packed { logic [1:0] a; logic [1:0] b; } z;
  } k [1:0];
endmodule
