interface ifc;
  localparam int A = 5, B = 3;
  localparam int P = A -> B;
  localparam int Q = P + 1;
endinterface
module top(output int o);
  ifc i();
  assign o = i.Q;
endmodule
