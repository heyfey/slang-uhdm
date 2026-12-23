interface ifc;
  function automatic int g(int p, int q = 3);
    return p + q;
  endfunction
  int y;
  assign y = g(1);
endinterface
module top(output int y);
  ifc u();
  assign y = u.y;
endmodule
