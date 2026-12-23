module dut(input int a, output int y);
  function automatic int f(int x);
    int p, q, r [2];
    begin
      int s, t [3], u;
      s = x;
      t[0] = s;
      u = t[0];
      p = u;
    end
    q = p;
    r[0] = q;
    return r[0];
  endfunction
  assign y = f(a);
endmodule
