module top(output logic [7:0] o, output logic [15:0] o2);
  localparam int W = 8;
  localparam type T = struct packed { logic [W-1:0] a; logic [W-1:0] b; };
  localparam T P = '{a: 8'd1, b: 8'd2};
  T v;
  assign v = P;
  assign o = v.a;
  assign o2 = 16'(T'(16'h0102));
endmodule
