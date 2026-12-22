// pass 784 verifier grid QV: n01 with the query over an element (`$high(d[0])`, the packed dimension)
module dut (input logic [3:0] d [5], output logic [7:0] o);
  wire [7:0] w = $high(d[0]);
  assign o = w;
endmodule
