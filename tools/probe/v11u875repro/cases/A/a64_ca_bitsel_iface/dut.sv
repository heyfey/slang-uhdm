interface ifc(input [10:0] v, output o);
  parameter [3:0] P = 8;
  assign o = v[P];
endinterface

module top(input [10:0] v, output o);
  ifc i(.v(v), .o(o));
endmodule
