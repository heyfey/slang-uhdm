module t(input logic [7:0] a, output logic [7:0] y);
  function automatic logic f(input logic x);
    reg signed m [2];
    m[0] = x;
    return m[0];
  endfunction
  assign y = {7'b0, f(a[0])};
endmodule
