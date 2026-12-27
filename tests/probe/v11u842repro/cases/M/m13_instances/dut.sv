`define ID sub x(.o(o[1])); sub i(.o(o[2]));
module sub(output logic o);
  assign o = 1'b1;
endmodule
module top(output logic [3:0] o);
  sub j0(.o(o[0]));
  `ID
  sub j(.o(o[3]));
endmodule
