module dut #(parameter int unsigned Seed = 7) (input logic [31:0] d, output logic [31:0] y);
  assign y = f(Seed) ^ d;
  function automatic logic [31:0] f(input int unsigned s);
    longint unsigned r = s * 3;
    return r[31:0];
  endfunction
endmodule
