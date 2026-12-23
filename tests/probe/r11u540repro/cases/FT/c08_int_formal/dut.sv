module dut #(parameter int Seed = 7) (input logic [31:0] d, output logic [31:0] y);
  assign y = f(Seed) ^ d;
  function automatic logic [31:0] f(input int s);
    return s + 1;
  endfunction
endmodule
