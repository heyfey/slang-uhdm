package pk;
  parameter int A = 3;
  parameter int B = 5;
endpackage
interface ifc;
  localparam int P = pk::A > 1 ? 4 : pk::B;
  logic [7:0] o;
  assign o = P;
endinterface
module top;
  ifc i0();
endmodule
