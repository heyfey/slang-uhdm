interface ifc;
  localparam bit [1:-1] P = 3'b101;
  logic o;
  assign o = P[0];
endinterface
module top(output logic o);
  ifc u();
  assign o = u.o;
endmodule
