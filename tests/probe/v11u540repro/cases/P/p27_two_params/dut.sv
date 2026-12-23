module dut #(parameter int unsigned Seed = 7, parameter int unsigned S2 = 3) (input logic [31:0] d, output logic [31:0] y);
  assign y = f(Seed) ^ f(S2) ^ d;
  function automatic logic [31:0] f(input int unsigned s);
    return s + 1;
  endfunction
endmodule
