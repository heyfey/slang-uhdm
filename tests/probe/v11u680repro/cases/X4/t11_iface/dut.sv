interface ifc;
  logic [7:0] m [0:1];
  assign m = '{default: 8'h21};
endinterface
module top(output logic [7:0] o);
  ifc u();
  assign o = u.m[0];
endmodule
