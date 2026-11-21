module dut(output int y);
  function automatic int f(int x);
    int t, u;
    t = 0;
    for (int i = 0; i < 10; i++) begin
      if (i == 2) continue;
      if (i == 5) break;
      u = 1;
      t = t + u;
    end
    return t;
  endfunction
  assign y = f(1);
endmodule
