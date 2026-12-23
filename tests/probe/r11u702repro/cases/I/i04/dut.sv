module dut #(parameter int N = 4) (input logic [N-1:0] a, output logic y);
  function automatic logic f(input logic [N-1:0] x);
    logic matched = 1'b0;
    for (int r = 0; r < N; r++) begin
      if (!matched && x[r]) matched = 1'b1;
    end
    return matched;
  endfunction
  assign y = f(a);
endmodule
