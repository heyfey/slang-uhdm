module top(input logic c, input int a, output int o);
  function automatic int f(input logic c, input int a);
    f = 0;
    if (c) begin : blk
      int t;
      t = a;
      f = t;
    end : blk
    else begin : other
      int e;
      e = -a;
      f = e;
    end : other
  endfunction
  assign o = f(c, a);
endmodule
