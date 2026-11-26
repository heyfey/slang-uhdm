module dut (input logic [7:0] a, output logic [7:0] p);
  logic [$bits(logic [7:0])-1:0] r;
  always_comb begin
    r = a;
    p = r + $bits(bit [2:0]);
  end
endmodule
