class C;
  logic [3:0] index;
endclass
module top(output logic o);
  C c;
  initial o = c.index[0];
endmodule
