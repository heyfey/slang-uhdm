localparam A = 16;
localparam [A:0] MAP = 5;
interface ifc();
  parameter D = MAP;
endinterface
module top();
  ifc i();
endmodule
