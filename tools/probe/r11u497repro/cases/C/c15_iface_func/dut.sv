interface ifc;
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  int v;
  assign v = f(2);
endinterface
module dut(output int y);
  ifc i();
  assign y = i.v;
endmodule
