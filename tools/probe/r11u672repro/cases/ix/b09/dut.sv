module dut(input logic [3:0] arr [4], output logic [3:0] x);
  int c;
  always_comb begin
    c = arr.find_first_index() with (item.index[0])[0];
    x = c[3:0];
  end
endmodule
