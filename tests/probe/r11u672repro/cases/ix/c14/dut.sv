module dut(input logic [3:0] arr [4], output logic [3:0] x);
  always_comb begin : blk
    logic [3:0] t;
    t = arr.xor() with (item.index [0] ? item : 4'h0);
    x = t;
  end
endmodule
