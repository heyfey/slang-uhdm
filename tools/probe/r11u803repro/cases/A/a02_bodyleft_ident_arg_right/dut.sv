// § pasteRunRunningLayout803 (abstention: a body identifier the paste does not join)
`define CAT(S) v``S & 1'b1
module top(output logic y);
  logic [3:0] v;
  assign v = 4'h5;
  assign y = `CAT([2]);
endmodule
