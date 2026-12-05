module dut (output int y);
  string s = "ab";
  initial begin
    y = 0;
    foreach (s[i]) y = y + s[i];
  end
endmodule
