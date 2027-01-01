// landing 881 z01: the written form of a parameter's value (base, size, underscores, case, sign) and its reads
module dut (output [31:0] a, output [31:0] b, output [31:0] c, output [31:0] d, output [31:0] e);
  parameter P_HEX  = 32'hDEAD_beef;
  parameter P_BIN  = 8'b1010_0101;
  parameter P_OCT  = 12'o7_77;
  parameter P_DEC  = 16'd1_000;
  parameter P_UNS  = 'h1F;
  parameter P_SGN  = 8'shF0;
  parameter P_BARE = 1_000;
  parameter P_NEG  = -5;
  localparam L_SUM = P_BARE + 1;
  localparam [7:0] L_RNG = 8'hA5;
  assign a = P_HEX;
  assign b = P_BIN + P_OCT;
  assign c = P_DEC | P_UNS;
  assign d = P_SGN + P_NEG;
  assign e = L_SUM + L_RNG;
endmodule
