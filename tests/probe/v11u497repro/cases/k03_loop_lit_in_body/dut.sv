module dut(output int y);
  function automatic int f(int x);
    int t, u;
    for (int i = 0; i < 1000; i++) begin
      u = 3;
      t = t + u;
    end
    return t;
  endfunction
  assign y = f(1);
endmodule
