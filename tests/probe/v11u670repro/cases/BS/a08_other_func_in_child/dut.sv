function automatic int g(int v);
  return v + 10;
endfunction
package pk;
  function automatic int f(int v);
    return v + 20;
  endfunction
endpackage
module sub(output int o);
  assign o = g(1);
endmodule
module top(output int b, output int c);
  initial begin : blk
    import pk::*;
    b = f(1);
  end
  sub u(.o(c));
endmodule
