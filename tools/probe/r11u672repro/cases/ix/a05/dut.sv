module dut(input logic [3:0] arr [4], output logic [3:0] x);
  assign x = arr.xor() with (item.index[0] ? item : 4'h0);
endmodule
