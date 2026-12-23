// evidence for § unitPortDimBind580 — an INTERFACE port with a $unit-sized dim: golden binds, and ours already did on the pristine binary (another path); the case differs elsewhere
localparam int W = 3;
interface ifc(input logic x [W]);
  logic v;
  assign v = x[0];
endinterface
module top(input logic a, output logic p);
  logic y [W];
  assign y = '{a, a, a};
  ifc i(.x(y));
  assign p = i.v;
endmodule
