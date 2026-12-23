module top(input logic c, input int a, output int o);
  function automatic int f(input logic c, input int a);
    f = 0;
    if (c) begin
      int outer;
      outer = a;
      begin
        int inner;
        inner = outer + 1;
        f = inner;
      end
    end
  endfunction
  assign o = f(c, a);
endmodule
