// varPortUnpackedIsArrayVar547: v11u547 attack VP/c11_nonansi_sized_hdr
module dut(a, o);
  input logic [3:0] a;
  output var logic [3:0] o [1:0];
  always_comb begin
    o[0] = a;
    o[1] = ~a;
  end
endmodule
