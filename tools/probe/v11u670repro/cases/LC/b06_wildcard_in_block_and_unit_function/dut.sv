function automatic int f(int v);
  return v + 10;
endfunction
package pk;
  function automatic int f(int v);
    return v + 20;
  endfunction
endpackage
module sub(output int o);
  assign o = f(1);
endmodule
module top(output int a, output int b, output int c);
  assign a = f(1);
  initial begin : blk
    import pk::*;
    b = f(1);
  end
  sub u(.o(c));
endmodule
