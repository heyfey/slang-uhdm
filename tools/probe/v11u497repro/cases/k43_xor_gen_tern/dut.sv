module dut #(parameter int P = 1) (input int a, output int y);
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  if ((P ^ 1) == 0) begin : G
    assign y = (P ^ 1) ? f(a) : f(a + 1);
  end
endmodule
