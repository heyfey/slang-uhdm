package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
  parameter s_t PS [2] = '{'{a: 4'd1, b: 4'd2}, '{a: 4'd3, b: 4'd4}};
  parameter string NM [2] = '{"a", "b"};
endpackage
module top(output logic [3:0] o, output int n);
  parameter logic [7:0] B [3] = '{8'd1, 8'd2, 8'd3};
  localparam bit F [2] = '{1'b0, 1'b1};
  assign o = pk::PS[1].a + B[2][3:0];
  assign n = F[1] ? pk::NM[0].len() : 0;
endmodule
