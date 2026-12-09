localparam int W = 4;
interface ifc;
  typedef logic [W-1:0] T;
  T [1:0] v;
endinterface
module top(output logic o);
  ifc u();
  assign o = u.v[0][0];
endmodule
