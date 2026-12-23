interface ifc;
  int v;
  function automatic int f(int x);
    int r;
    r = x;
    while (r > 0) begin
      int t;
      t = r - 1;
      r = t;
    end
    return r;
  endfunction
endinterface
module dut(input int a, output int y);
  ifc i();
  assign y = i.f(a);
endmodule
