module top(input int a, output int o);
  always_comb begin
    reg [3:0] la [1:-1];
    la[0] = a;
    o = la[0];
  end
endmodule
