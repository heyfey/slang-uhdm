typedef logic [7:0] b8_t;
module dut (output int o);
  always_comb begin
    o = 0;
    while (o < b8_t'{default: 1'b1}) o = o + 64;
  end
endmodule
