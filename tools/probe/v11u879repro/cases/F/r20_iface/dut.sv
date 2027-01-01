interface ifc;
  parameter real P = 2.0;
  localparam U = P;
  localparam real R = P;
  localparam [63:0] W = P;
endinterface
module top;
  ifc i();
endmodule
