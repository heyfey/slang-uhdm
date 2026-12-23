module top(output int o);
  initial for (int i = 0; i < 2; i++) begin
    int la [2:-1];
    la[0] = i;
    o = la[0];
  end
endmodule
