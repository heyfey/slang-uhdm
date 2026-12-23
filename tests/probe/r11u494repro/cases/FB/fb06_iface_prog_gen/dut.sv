interface ifc;
  function automatic int f(int x);
    int t;
    t = x;
    return t;
  endfunction
endinterface
program prg;
  function automatic int f(int x);
    int t;
    t = x;
    return t;
  endfunction
endprogram
module dut(input int a, output int y);
  ifc i0();
  if (1) begin : g
    function automatic int f(int x);
      int t;
      t = x;
      return t;
    endfunction
  end
  assign y = g.f(a) + i0.f(a);
endmodule
