module dut #(parameter int unsigned Seed = 7) (input logic [31:0] d, output logic [31:0] y);
  assign y = f(Seed, d) ^ d;
  function automatic logic [31:0] f(input int unsigned s, input logic [31:0] t);
    return s + t;
  endfunction
endmodule
