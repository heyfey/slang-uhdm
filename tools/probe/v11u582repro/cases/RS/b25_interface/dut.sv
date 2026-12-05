interface ifc;
  localparam real P = 3.0;
  logic [31:0] q;
  assign q = P;
endinterface
module top;
  ifc i();
endmodule
