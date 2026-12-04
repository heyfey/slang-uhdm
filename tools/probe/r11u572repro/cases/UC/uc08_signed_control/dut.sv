// control: $signed abstains
module dut (out);
  output wire [31:0] out;
  assign out = $signed({8'ha4});
endmodule
