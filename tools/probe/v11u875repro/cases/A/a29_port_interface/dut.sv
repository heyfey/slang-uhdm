interface ifc(input [3:0] a);
endinterface

module top(input [10:0] v, input w, output [3:0] o);
  parameter [3:0] P = 8;
  ifc i(.a(P));
endmodule
