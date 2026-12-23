module m;
  reg [4:0] foo [0:3];
  initial begin
    foreach (foo[ia]) foo[ia] = ia;
  end
endmodule
module top;
  m u1 ();
  m u2 ();
endmodule
