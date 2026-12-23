interface ifc;
  function automatic int g(int a = 1, int b = 2); return a * b; endfunction
endinterface
module sub;
  function automatic int h(int a = 1, int b = 2); return a - b; endfunction
endmodule
module top;
  ifc i();
  sub u();
  int r, s;
  initial begin
    r = i.g(, 3);
    s = u.h(, 4);
  end
endmodule
