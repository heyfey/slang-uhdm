package pk;
  typedef logic [2:0] size_t;
endpackage
interface ifc (input logic [7:0] a);
  logic [2:0] s;
  assign s = pk::size_t'(a);
endinterface
module dut (input logic [7:0] a, output logic [2:0] o);
  ifc u(.a(a));
  assign o = u.s;
endmodule
