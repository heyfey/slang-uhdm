module top;
  int foo [0:3];
  initial begin
    foreach (foo[ia]) foo[ia] = ia;
  end
endmodule
