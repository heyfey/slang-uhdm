// control: '1 to a part-select in an always_comb (not a function)
module dut(input logic [7:0] s, output logic [7:0] y);
  always_comb begin
    y = s;
    y[3:1] = '1;
  end
endmodule
