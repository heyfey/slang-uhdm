module dut(input logic [3:0] arr [4], output logic [31:0] x);
  always_comb begin
    x = arr.sum() with (item.index[0]);
  end
endmodule
