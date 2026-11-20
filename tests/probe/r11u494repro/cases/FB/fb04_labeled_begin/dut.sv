module dut(input int a, output int y);
  function automatic int f(int x);
    lbl: begin
      int t;
      t = x;
      return t;
    end
  endfunction
  assign y = f(a);
endmodule
