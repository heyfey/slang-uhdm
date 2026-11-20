program automatic prg(input int a);
  function int f(int x);
    int t;
    t = x;
    return t;
  endfunction
  task automatic tk(input int x);
    int u;
    begin
      int v;
      v = x;
      u = v;
    end
  endtask
  initial tk(f(a));
endprogram
module dut(input int a, output int y);
  prg p(a);
  assign y = a;
endmodule
