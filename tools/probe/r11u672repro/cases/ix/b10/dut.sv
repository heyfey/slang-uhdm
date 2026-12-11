module dut(input logic [3:0] arr [4], output logic [3:0] x);
  always_comb begin
    x = arr.xor(e) with (e.index[0] ? e : 4'h0);
  end
endmodule
