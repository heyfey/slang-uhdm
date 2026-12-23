module dut(input logic [3:0] a, input logic [3:0] b, output logic [3:0] y);
  let add(x, z = b) = x + z + x;
  assign y = add(a);
endmodule
