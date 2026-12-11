module dut(input logic [3:0] arr [4], output logic [3:0] x);
  parameter int P = 1;
  always_comb begin
    x = arr.xor() with (item.index[P] ? item : 4'h0);
  end
endmodule
