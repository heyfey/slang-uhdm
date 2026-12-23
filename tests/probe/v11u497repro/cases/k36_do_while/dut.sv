module dut(output int y);
  function automatic int f(int x);
    int t;
    t = 0;
    do begin
      t = t + 1;
    end while (t < x);
    t = 9;
    return t;
  endfunction
  assign y = f(3);
endmodule
