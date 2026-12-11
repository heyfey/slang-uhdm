module top;
  reg [3:0][4:0] foo;
  initial begin
    foreach (foo[ia]) foo[ia] = ia;
  end
endmodule
