// control: a concat wider than the Lhs is truncated (already equal)
module dut (out);
  output wire [3:0] out;
  assign out = $unsigned({8'ha4});
endmodule
