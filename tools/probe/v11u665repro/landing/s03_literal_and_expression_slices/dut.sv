module top #(parameter W = 4)(input logic [31:0] a, output logic [31:0] o [3]);
  assign o[0] = {<<8{a}};
  assign o[1] = {<<(W*2){a}};
  assign o[2] = {<<{a}};
endmodule
