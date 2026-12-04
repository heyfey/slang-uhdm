// residue: a bare literal argument is the definition's own constant re-sized in place (another rule)
module dut (out);
  output wire [31:0] out;
  assign out = $unsigned(8'ha4);
endmodule
