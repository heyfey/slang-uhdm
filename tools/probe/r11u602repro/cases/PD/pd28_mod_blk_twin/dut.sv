module top(output int o);
  reg [3:0] la [1:-1];
  initial begin
    la[0] = 1;
    o = la[0];
  end
endmodule
