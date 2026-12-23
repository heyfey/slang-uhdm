interface bus_if(input int a);
  int y;
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
  assign y = f(a);
endinterface
module dut(input int a, output int y);
  bus_if bi(a);
  assign y = bi.y;
endmodule
