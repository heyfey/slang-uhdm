module dut(input logic [7:0] a, output logic [7:0] z);
  always_comb begin
    var [1:0][3:0] x;
    x = a;
    z = x;
  end
endmodule
