module dut(input logic [7:0] a, output logic [7:0] rev);
  task automatic t(input logic [7:0] x, output logic [7:0] o);
    o = '0;
    for (int i = 0, j = 7; i < 8; i++, j--)
      o[j] = x[i];
  endtask
  always_comb t(a, rev);
endmodule
