module top(input logic a, b, output logic o);
  let f(x, y) = x || y;
  always_comb begin
    if (f(a, b)) o = 1'b1;
    else o = 1'b0;
  end
endmodule
