module dut(input logic [7:0] a, output logic [7:0] z);
  always_comb begin
    var [7:0] x = 8'h5;
    x = a;
    z = x;
  end
endmodule
