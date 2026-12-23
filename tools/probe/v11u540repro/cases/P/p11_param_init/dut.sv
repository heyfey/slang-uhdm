module dut #(parameter int unsigned Seed = 7) (input logic [31:0] d, output logic [31:0] y);
  localparam logic [31:0] L = f(Seed) ^ 32'd3;
  assign y = L ^ d;
  function automatic logic [31:0] f(input int unsigned s);
    return s + 1;
  endfunction
endmodule
