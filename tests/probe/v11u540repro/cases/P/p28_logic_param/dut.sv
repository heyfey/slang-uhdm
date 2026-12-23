module dut #(parameter logic [7:0] Seed = 8'd7) (input logic [31:0] d, output logic [31:0] y);
  assign y = f(Seed) ^ d;
  function automatic logic [31:0] f(input int unsigned s);
    return s + 1;
  endfunction
endmodule
