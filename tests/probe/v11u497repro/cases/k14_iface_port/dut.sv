interface bus_if;
  function automatic int f(int x);
    int t;
    t = 5;
    return t + x;
  endfunction
endinterface
module sub(bus_if b, input int a, output int y);
  assign y = b.f(a);
endmodule
module dut(input int a, output int y);
  bus_if bi();
  sub s(.b(bi), .a(a), .y(y));
endmodule
