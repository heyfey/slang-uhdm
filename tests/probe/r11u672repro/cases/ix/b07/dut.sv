module dut(input logic [3:0] arr [4], output logic [3:0] x);
  int i;
  always_comb begin
    x = arr.xor() with (item.index[i] ? item : 4'h0);
  end
endmodule
