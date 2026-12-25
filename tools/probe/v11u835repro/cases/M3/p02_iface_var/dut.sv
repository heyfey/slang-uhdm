interface ifc;
  logic [3:0] x = 8'h42;
endinterface
module top(input logic [15:0] t, output logic [15:0] y);
  ifc i();
  assign y = i.x ^ t;
endmodule
