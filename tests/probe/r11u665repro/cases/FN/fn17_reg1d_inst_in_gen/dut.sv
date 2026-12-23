module m;
  reg [4:0] foo [0:3];
  initial begin
    foreach (foo[ia]) foo[ia] = ia;
  end
endmodule
module top;
  for (genvar i = 0; i < 2; i++) begin : g
    m u ();
  end
endmodule
