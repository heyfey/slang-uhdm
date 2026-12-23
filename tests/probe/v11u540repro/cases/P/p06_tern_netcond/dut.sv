module dut #(parameter int unsigned Seed = 7) (input logic [31:0] d, output logic [31:0] y);
  assign y = d[0] ? f(Seed) : 32'd0;
  function automatic logic [31:0] f(input int unsigned s);
    return s + 1;
  endfunction
endmodule
