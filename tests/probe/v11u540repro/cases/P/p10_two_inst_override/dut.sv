module m #(parameter int unsigned Seed = 7) (input logic [31:0] d, output logic [31:0] y);
  assign y = f(Seed) ^ d;
  function automatic logic [31:0] f(input int unsigned s);
    return s + 1;
  endfunction
endmodule
module dut (input logic [31:0] d, output logic [31:0] y1, y2);
  m #(.Seed(3)) i1 (.d(d), .y(y1));
  m i2 (.d(d), .y(y2));
endmodule
