// a $unit:: parameter as a part-select bound in a statement
parameter int K = 4;
module dut(input logic [7:0] a, output logic [7:0] z);
  always_comb begin
    z = '0;
    z[3:0] = a[$unit::K-1:0];
  end
endmodule
