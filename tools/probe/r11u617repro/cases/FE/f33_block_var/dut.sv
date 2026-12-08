module dut #(parameter int N = 3) (input logic [N-1:0] s, output logic o);
  always_comb begin : blk
    logic [N-1:0] y;
    y = s;
    o = 1'b0;
    foreach (y[i]) o |= y[i];
  end
endmodule
