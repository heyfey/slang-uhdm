interface ifc;
  localparam int W = 6;
  logic [23:0] a, o;
  assign o = {<<W{a}};
endinterface
module dut (input logic [23:0] a, output logic [23:0] o);
  ifc i ();
  assign i.a = a;
  assign o = i.o;
endmodule
