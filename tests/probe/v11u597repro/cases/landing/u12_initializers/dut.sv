module top(input logic c, input int a, output int o);
  function automatic int f(input logic c, input int a);
    f = 0;
    if (c) begin
      int x = a;
      int y = x + 1;
      logic [7:0] z = 8'hff;
      f = x + y + z;
    end
  endfunction
  assign o = f(c, a);
endmodule
