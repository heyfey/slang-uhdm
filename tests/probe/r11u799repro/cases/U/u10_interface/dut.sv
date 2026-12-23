localparam [16:0] MAP = 5;
interface ifc();
  parameter D = MAP;
endinterface
module top();
  ifc u();
endmodule
