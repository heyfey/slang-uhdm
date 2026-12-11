module dut #(parameter W = 4) (input logic [31:0] a, output logic [31:0] o, p, q);
  assign o = {<<byte{a}};
  assign p = {<<8{a}};
  assign q = {<<W*2{a}};
endmodule
