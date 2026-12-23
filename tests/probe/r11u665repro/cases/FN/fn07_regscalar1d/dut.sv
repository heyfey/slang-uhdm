module top;
  reg foo [0:3];
  initial begin
    foreach (foo[ia]) foo[ia] = 1'b1;
  end
endmodule
