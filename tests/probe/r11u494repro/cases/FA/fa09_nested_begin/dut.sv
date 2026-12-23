module dut(input int a, output int y);
  function automatic int f(int x);
    begin
      begin
        int t;
        t = x + 1;
        return t;
      end
    end
  endfunction
  assign y = f(a);
endmodule
