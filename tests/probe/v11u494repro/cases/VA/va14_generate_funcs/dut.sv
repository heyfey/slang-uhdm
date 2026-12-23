module dut #(parameter int P = 1) (input int a, output int y [2]);
  for (genvar g = 0; g < 2; g++) begin : G
    function automatic int f(int x);
      int t;
      begin
        int u;
        u = x + g;
        t = u;
      end
      return t;
    endfunction
    assign y[g] = f(a);
  end
  if (P) begin : H
    function automatic int h(int x);
      int k;
      k = x;
      return k;
    endfunction
    function int hs(int x);
      int ks;
      ks = x;
      return ks;
    endfunction
  end
endmodule
