module dut(output longint y);
  initial begin
    y = 0;
    for (longint i = 0, j = 3; i < 4; i++, j--)
      y = y + i * j;
  end
endmodule
