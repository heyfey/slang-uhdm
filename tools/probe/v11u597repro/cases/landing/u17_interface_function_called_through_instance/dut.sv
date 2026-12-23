interface ifc;
  function automatic int f(input logic c, input int a);
    f = a;
    if (c) begin int t; t = a + 7; f = t; end
  endfunction
endinterface
module top(input logic c, input int a, output int o);
  ifc i();
  assign o = i.f(c, a);
endmodule
