interface ifc(input logic [7:0] a);
  logic [7:0] y;
  assign y = '{7: a[0], default: a[1]};
endinterface
module dut(input logic [7:0] a, output logic [7:0] y);
  ifc i(a);
  assign y = i.y;
endmodule
