// varPortUnpackedIsArrayVar547: v11u547 attack VP/c09_nonansi_separate_hdr_names
module dut(a, b, o, p);
  input logic [3:0] a;
  input logic [3:0] b;
  output var logic [3:0] o [2];
  output var logic [3:0] p [3];
  assign o[0] = a;
  assign o[1] = b;
  assign p[0] = a;
  assign p[1] = b;
  assign p[2] = a ^ b;
endmodule
