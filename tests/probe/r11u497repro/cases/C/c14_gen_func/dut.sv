module dut(input int a, output int y);
  if (1) begin : g
    function automatic int f(int x);
      int t;
      t = 5;
      return t + x;
    endfunction
    assign y = f(a);
  end
endmodule
