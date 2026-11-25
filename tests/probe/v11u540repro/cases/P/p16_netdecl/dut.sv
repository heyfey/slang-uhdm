module dut #(parameter int unsigned Seed = 7) (input logic [31:0] d, output logic [31:0] y);
  wire [31:0] w = f(Seed) ^ d;
  assign y = w;
  function automatic logic [31:0] f(input int unsigned s);
    return s + 1;
  endfunction
endmodule
