module top(input logic [1:0] a, b, output logic [1:0] o);
  let f(x, y) = x & y;
  for (genvar g = 0; g < 2; g++) begin : gb
    assign o[g] = f(a[g], b[g]);
  end
endmodule
