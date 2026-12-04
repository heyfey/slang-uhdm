// control (residue): a replication argument abstains (its reduce writes a decompile)
module dut (out);
  output wire [31:0] out;
  assign out = $unsigned({2{4'h5}});
endmodule
