interface ifc;
  parameter A = 1'b1;
  localparam [3:0] P = A;
  foo u(.x(P));
endinterface
module top(input a, input [15:0] v, output y);
  ifc i();
  assign y = a;
endmodule
