module dut(input logic [3:0] a, output logic [3:0] y);
  var logic [3:0] v [2];
  always_comb begin v[0] = a; v[1] = ~a; end
  assign y = v[0] ^ v[1];
endmodule
