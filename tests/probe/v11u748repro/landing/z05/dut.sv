package pk;
  typedef struct packed {
    logic [3:0] a;
    logic [7:0] b;
  } info_t;
  parameter info_t InfoDefault = '{a: 4'd1, b: 8'd2};
  parameter info_t Tab [2] = '{
    '{a: 4'd3, b: 8'd10},
    '{a: 4'd5, b: 8'd20}
  };
endpackage
module leaf import pk::*; #(parameter info_t Info = InfoDefault) (input logic [7:0] d, output logic [7:0] q, output logic [3:0] r, output logic t);
  always_comb begin
    q = d + Info.b;
  end
  assign r = Info.a + 4'd1;
  assign t = (Info.a == 4'd3) ? d[0] : d[1];
endmodule
module top import pk::*; (input logic [7:0] d, output logic [7:0] q0, q1, output logic [3:0] r0, r1, output logic t0, t1);
  leaf #(.Info(Tab[0])) u0 (.d(d), .q(q0), .r(r0), .t(t0));
  leaf #(.Info(Tab[1])) u1 (.d(d), .q(q1), .r(r1), .t(t1));
endmodule
