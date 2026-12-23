// control: x digits abstain
module dut (out);
  output wire [31:0] out;
  assign out = $unsigned({4'hx, 4'h1});
endmodule
