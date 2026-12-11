module top #(parameter W = 8)(input logic [31:0] a, output logic [31:0] o, output logic [31:0] p);
  assign o = {<<W{a}};
  assign p = {>>W{a}};
endmodule
