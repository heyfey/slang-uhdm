// pass 784 verifier grid QV: n01 with the query a concatenation operand (`{4'd0, $high(d)}`)
module dut (input logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w = {4'd0, $high(d)};
  assign o = w;
endmodule
