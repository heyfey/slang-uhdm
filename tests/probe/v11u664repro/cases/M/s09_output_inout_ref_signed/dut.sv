module top(input logic a, output logic o);
  function automatic void f(input signed b, output signed c, inout signed d);
    c = b;
    d = b;
  endfunction
  logic x, y;
  always_comb begin
    y = a;
    f(a, x, y);
  end
  assign o = x ^ y;
endmodule
