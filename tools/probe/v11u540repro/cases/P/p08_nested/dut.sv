module dut #(parameter int unsigned Seed = 7) (input logic [31:0] d, output logic [31:0] y);
  assign y = g(f(Seed)) ^ d;
  function automatic logic [31:0] f(input int unsigned s);
    return s + 1;
  endfunction
  function automatic logic [31:0] g(input logic [31:0] s);
    return s << 1;
  endfunction
endmodule
