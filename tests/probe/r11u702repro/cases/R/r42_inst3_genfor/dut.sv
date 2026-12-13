module child(input logic [1:0] a, input logic b, output logic [1:0] y);
  function automatic logic f(input logic x, input logic z);
    logic acc = x | z;
    logic matched = 1'b0;
    matched = matched | acc;
    return matched;
  endfunction
  for (genvar g = 0; g < 2; g++) begin : gl
    assign y[g] = f(a[g], b);
  end
endmodule
module dut(input logic [1:0] a, input logic b, output logic [1:0] y0, output logic [1:0] y1, output logic [1:0] y2);
  child u0 (.a(a), .b(b), .y(y0));
  child u1 (.a(a), .b(b), .y(y1));
  child u2 (.a(a), .b(b), .y(y2));
endmodule
