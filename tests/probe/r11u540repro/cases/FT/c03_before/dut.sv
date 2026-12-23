module dut #(parameter int unsigned Seed = 7) (input logic [31:0] d, output logic [31:0] y);
  function automatic logic [31:0] f(input int unsigned s);
    return s + 1;
  endfunction
  assign y = f(Seed) ^ d;
endmodule
