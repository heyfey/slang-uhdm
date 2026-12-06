module top(input logic c, input int a, output int o);
  function automatic int f(input logic c, input int a);
    f = 0;
    for (int i = 0; i < 2; i++) begin
      while (c) begin int in_for; in_for = a; f = in_for; break; end
    end
    if (c) begin int after_for; after_for = a; f = f + after_for; end
  endfunction
  assign o = f(c, a);
endmodule
