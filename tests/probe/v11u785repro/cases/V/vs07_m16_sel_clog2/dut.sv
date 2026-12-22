// § ternArmSelLhsTop785v: the implementer's m16 (a select Lhs of a top module with no instance), moved here: now equal
module top #(parameter int P = 0) (input logic [31:0] a, output logic [31:0] o2);
  logic [31:0] arr [2];
  assign arr[0] = (P == 0) ? $clog2(33) : '0;
endmodule
