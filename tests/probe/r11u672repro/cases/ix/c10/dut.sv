module dut(input logic [3:0] arr [4], output logic [3:0] x);
  logic [3:0] t;
  always_comb begin
    t = '0;
    for (int k = 0; k < 2; k++)
      t = t + (arr.sum() with (item.index[k] ? item : 4'h0));
    x = t;
  end
endmodule
