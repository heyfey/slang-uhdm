module sub(input logic [7:0] a, output logic [7:0] z);
  always_comb begin
    var signed [7:0] x;
    x = a;
    z = x;
  end
endmodule
module dut(input logic [7:0] a, output logic [7:0] z1, z2);
  sub u1(a, z1);
  sub u2(a, z2);
endmodule
