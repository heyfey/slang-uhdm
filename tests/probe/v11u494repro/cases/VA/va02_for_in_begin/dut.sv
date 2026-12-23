module dut(input int a, output int y);
  function automatic int f(int x);
    int acc;
    acc = 0;
    begin : outer
      int k;
      k = x;
      for (int i = 0; i < 4; i++) begin
        int t;
        t = i;
        begin
          int u;
          u = t;
          acc += u;
        end
      end
      acc += k;
    end
    return acc;
  endfunction
  assign y = f(a);
endmodule
