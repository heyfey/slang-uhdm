module top(output logic [7:0] o);
  localparam int W = 8;
  localparam type T = struct packed { logic [W-1:0] a; logic [W-1:0] b; };
  localparam T P = '{a: 8'd1, b: 8'd2};
  localparam T J [2] = '{'{a: 8'd3, b: 8'd4}, '{a: 8'd5, b: 8'd6}};
  assign o = P.a;
endmodule
