module top(input logic [2:0] a, output logic [31:0] o [3]);
  function automatic int f(input signed b, input unsigned c);
    return b + c;
  endfunction
  for (genvar i = 0; i < 3; i++) begin : g
    always_comb o[i] = f(a[i], a[0]);
  end
endmodule
