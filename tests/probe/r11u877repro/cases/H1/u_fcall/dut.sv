module top;
  logic a;
  sub u(.a(a));
  function automatic logic f(input logic x);
    return x;
  endfunction
  initial begin
    a = f(u.s);
  end
endmodule
