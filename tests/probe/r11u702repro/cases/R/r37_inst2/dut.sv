module child(input logic a, input logic b, output logic y);
  function automatic logic f(input logic x, input logic z);
    logic acc = x | z;
    logic matched = 1'b0;
    matched = matched | acc;
    return matched;
  endfunction
  assign y = f(a, b);
endmodule
module dut(input logic a, input logic b, output logic y0, output logic y1);
  child u0 (.a(a), .b(b), .y(y0));
  child u1 (.a(b), .b(a), .y(y1));
endmodule
