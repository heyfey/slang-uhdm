module top;
  for (genvar i = 0; i < 3; i++) begin : g
    reg [4:0] foo [0:3];
    initial begin
      foreach (foo[ia]) foo[ia] = ia;
    end
  end
endmodule
