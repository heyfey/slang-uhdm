interface ifc;
  if (1) begin : g
    bit [3:0] m [4];
    byte n [2];
  end
endinterface
module top(output logic y);
  ifc u();
  assign y = ^u.g.m[0];
endmodule
