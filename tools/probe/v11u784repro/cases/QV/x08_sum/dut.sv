// pass 784 verifier grid QV: n01 with the query in an expression (`$high(d) + $low(d)`)
module dut (input logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w = $high(d) + $low(d);
  assign o = w;
endmodule
