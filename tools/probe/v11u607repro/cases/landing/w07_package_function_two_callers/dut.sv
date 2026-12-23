package util_pkg;
  function automatic int bump(int a, int k = 9);
    return a + k;
  endfunction
endpackage
module leaf (input int x, output int y);
  assign y = util_pkg::bump(x);
endmodule
module dut (input int x, output int y, y2);
  leaf u (.x(x), .y(y));
  assign y2 = util_pkg::bump(x);
endmodule
