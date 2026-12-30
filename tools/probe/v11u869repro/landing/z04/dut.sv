module top(input var reg d, output var reg q, input logic clk);
  function automatic logic f(input logic x);
    const logic k = 1'b1;
    return x ^ k;
  endfunction
  initial begin : b
    const static reg loc = 1'b0;
    q = f(loc);
  end
  always @(posedge clk) q <= f(d);
endmodule
