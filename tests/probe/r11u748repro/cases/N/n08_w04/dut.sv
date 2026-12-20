package pk;
  typedef struct packed {
    logic [3:0] a;
    logic [7:0] b;
    logic       c;
  } info_t;
  parameter info_t InfoDefault = '{a: 4'd1, b: 8'd2, c: 1'b0};
  parameter info_t Tab [3] = '{
    '{a: 4'd3, b: 8'd10, c: 1'b1},
    '{a: 4'd5, b: 8'd20, c: 1'b0},
    '{a: 4'd7, b: 8'd30, c: 1'b1}
  };
endpackage
module leaf_a import pk::*; #(parameter info_t Info = InfoDefault) (output logic [3:0] q);
  assign q = Info.a;
endmodule
module leaf_ab import pk::*; #(parameter info_t Info = InfoDefault) (output logic [3:0] q, output logic [7:0] r, output logic s);
  assign q = Info.a;
  assign r = Info.b;
  assign s = Info.c;
endmodule
module top import pk::*; (output logic [3:0] q0, q1, q2, q3, output logic [7:0] r1, r3, output logic s1, s3);
  leaf_a  #(.Info(Tab[0])) u0 (.q(q0));
  leaf_ab #(.Info(Tab[1])) u1 (.q(q1), .r(r1), .s(s1));
  leaf_a  #(.Info(Tab[2])) u2 (.q(q2));
  leaf_ab u3 (.q(q3), .r(r3), .s(s3));
endmodule
