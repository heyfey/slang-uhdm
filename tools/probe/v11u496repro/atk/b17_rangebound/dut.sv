package p1;
  parameter logic [1:0] C0 = 2'b01;
  parameter int X = {C0, 2'b11};
endpackage
module dut (input logic [p1::X:0] i, output logic o);
  logic [p1::X-1:0] w;
  assign w = i[p1::X-1:0];
  assign o = ^w;
endmodule
