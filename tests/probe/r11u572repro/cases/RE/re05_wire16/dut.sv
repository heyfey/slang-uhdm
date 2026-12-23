// § realParamReuseKeepsSize572: a declared wire target
module dut (output o0);
  wire [15:0] w;
  localparam real R = 3.75;
  assign w = R;
  assign o0 = w[0];
endmodule
