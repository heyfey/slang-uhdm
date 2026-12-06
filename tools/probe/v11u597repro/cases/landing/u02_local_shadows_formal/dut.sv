module top(input logic c, input int a, output int o);
  function automatic int f(input logic c, input int a);
    f = a;
    if (c) begin int a; a = 5; f = a; end
  endfunction
  assign o = f(c, a);
endmodule
