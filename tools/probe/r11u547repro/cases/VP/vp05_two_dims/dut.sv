// § varPortUnpackedIsArrayVar547: two unpacked dimensions
module dut(input logic [3:0] a, output var logic [3:0] o [2][3]);
  for (genvar i = 0; i < 2; i++) begin : g
    for (genvar j = 0; j < 3; j++) begin : h
      assign o[i][j] = a + 4'(i + j);
    end
  end
endmodule
