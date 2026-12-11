module dut(input logic [7:0] a, output logic [7:0] z);
  always_comb begin
    var signed x;
    x = a;
    z = x;
  end
endmodule
