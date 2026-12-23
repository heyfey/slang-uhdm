// a $unit:: parameter as a for-loop bound and a repeat count
parameter int N = 4;
module dut(input logic [7:0] a, output int z);
  always_comb begin
    z = 0;
    for (int i = 0; i < $unit::N; i++) z += a[i];
    repeat ($unit::N) z++;
  end
endmodule
