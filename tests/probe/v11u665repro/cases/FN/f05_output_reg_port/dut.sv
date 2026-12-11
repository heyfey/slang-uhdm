module dut (output reg [7:0] v [4]);
  initial foreach (v[i]) v[i] = 8'd0;
endmodule
