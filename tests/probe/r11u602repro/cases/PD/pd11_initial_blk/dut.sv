module top(output int o);
  initial begin
    reg [3:0] la [1:-1];
    la[0] = 1;
    o = la[0];
  end
endmodule
