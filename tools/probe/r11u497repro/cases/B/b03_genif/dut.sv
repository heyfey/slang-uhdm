module dut(output int y);
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  if (f(1) > 3) begin : g
    assign y = 1;
  end
endmodule
