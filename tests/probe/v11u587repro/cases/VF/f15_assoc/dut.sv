module dut (output int y);
  int q[string];
  initial begin
    y = 0;
    foreach (q[i]) y = y + q[i];
  end
endmodule
