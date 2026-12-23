`define INST(n) sub n``_u(.o(y))
module sub(output logic o); assign o = 1'b1; endmodule
module top(output logic y);
  `INST(abc);
endmodule
