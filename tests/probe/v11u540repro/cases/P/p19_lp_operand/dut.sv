module dut #(parameter int unsigned Seed = 7) (input logic [31:0] d, output logic [31:0] y);
  localparam logic [31:0] K = 32'd5;
  assign y = f(Seed) ^ K;
  function automatic logic [31:0] f(input int unsigned s);
    return s + 1;
  endfunction
endmodule
