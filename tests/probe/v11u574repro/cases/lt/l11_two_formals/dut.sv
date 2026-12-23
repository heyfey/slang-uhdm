module dut(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  let mix(x, z) = (x & z) | (x ^ z);
  assign y = mix(a, b);
endmodule
