interface ifc;
  localparam int W = 8;
  localparam type T = struct packed { logic [W-1:0] a; logic [W-1:0] b; };
  localparam T P = '{a: 8'd1, b: 8'd2};
  localparam T J = '{a: 8'd3, b: 8'd4};
  logic [7:0] x;
  assign x = P.a;
endinterface
module top(output logic [7:0] o);
  ifc i();
  assign o = i.x;
endmodule
