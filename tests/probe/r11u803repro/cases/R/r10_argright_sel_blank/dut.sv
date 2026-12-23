// § pasteRunRunningLayout803
`define CAT(A, S) A`` S & 1'b1
module top(output logic y);
  logic [3:0] v;
  assign v = 4'h5;
  assign y = `CAT(v, [2]);
endmodule
