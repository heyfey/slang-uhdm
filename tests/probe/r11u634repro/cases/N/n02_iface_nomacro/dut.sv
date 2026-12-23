interface ifc;
  logic [31:0] a;
endinterface
module dut(input logic [31:0] x0, x1, output logic [15:0] d0, d1);
  ifc r[2] ();
  assign r[0].a = x0;
  assign r[1].a = x1;
  assign d0 = 16'(r[0].a[$clog2(256)-1:0]);
  assign d1 = 16'(r[1].a[$clog2(4096)-1:0]);
endmodule
