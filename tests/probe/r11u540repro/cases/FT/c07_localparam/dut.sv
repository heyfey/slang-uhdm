module dut (input logic [31:0] d, output logic [31:0] y);
  localparam int unsigned Seed = 7;
  assign y = f(Seed) ^ d;
  function automatic logic [31:0] f(input int unsigned s);
    return s + 1;
  endfunction
endmodule
