// § pasteRunRunningLayout803
`define A(n) n``_arr [2] & 1'b1
module top(output logic y);
  logic [3:0] xyz_arr;
  assign xyz_arr = 4'h5;
  assign y = `A(xyz);
endmodule
