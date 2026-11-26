// varPortUnpackedIsArrayVar547: v11u547 attack VP/c03_nonansi_in
module dut(i, y);
  input var logic [3:0] i [2];
  output logic [3:0] y;
  assign y = i[0] & i[1];
endmodule
