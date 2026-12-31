interface ifc;
  parameter [15:0] P = "ab";
  logic [15:0] w = P;
endinterface
module top;
  ifc i();
endmodule
