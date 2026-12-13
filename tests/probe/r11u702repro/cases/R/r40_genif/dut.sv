module dut #(parameter bit E = 1) (input logic a, input logic b, output logic y);
  function automatic logic f(input logic x, input logic z);
    logic acc = x | z;
    logic matched = 1'b0;
    matched = matched | acc;
    return matched;
  endfunction
  if (E) begin : gi
    assign y = f(a, b);
  end else begin : ge
    assign y = a;
  end
endmodule
