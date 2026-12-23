// function in child generate for three
module child(input logic a, output logic y);
  function logic f(input logic b, input logic c);
    return b ^ c;
  endfunction
  always_comb y = f(a, 1'b1);
endmodule
module top(input logic a, output logic [2:0] y);
  for (genvar g = 0; g < 3; g++) begin : gf
    child u(.a(a), .y(y[g]));
  end
endmodule
