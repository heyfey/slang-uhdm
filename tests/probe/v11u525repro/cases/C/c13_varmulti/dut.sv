module dut(input logic [3:0] a, output logic [3:0] y);
  var logic [3:0] v, w;
  always_comb begin v = a; w = ~a; end
  assign y = v ^ w;
endmodule
