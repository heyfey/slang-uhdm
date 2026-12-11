module dut #(parameter E = 1) (input logic a, output logic y);
  if (E) begin : gi
    function logic f(input signed b);
      return b;
    endfunction
    always_comb y = f(a);
  end
endmodule
