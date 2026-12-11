module top;
  reg [4:0] foo [0:3];
  always_comb begin
    foreach (foo[ia]) foo[ia] = ia;
  end
endmodule
