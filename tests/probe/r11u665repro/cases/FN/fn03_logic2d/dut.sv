module top;
  logic [4:0] foo [0:3][0:7];
  initial begin
    foreach (foo[ia, ib]) foo[ia][ib] = ia + ib;
  end
endmodule
