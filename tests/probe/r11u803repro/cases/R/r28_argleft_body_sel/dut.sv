// § pasteRunRunningLayout803
`define CAT(A) A``[2] & 1'b1
module top(output logic y);
  logic [3:0] v;
  assign v = 4'h5;
  assign y = `CAT(v);
endmodule
