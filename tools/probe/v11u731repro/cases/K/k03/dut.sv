module child #(parameter type it_t = logic, parameter it_t INT = '0, parameter it_t SECOND = '0) (output logic [63:0] o);
  assign o = 64'(INT) ^ 64'(SECOND);
endmodule
module arr #(parameter type it_t = logic, parameter it_t A [2] = '{default: '0}) (output logic [63:0] o);
  assign o = 64'(A[1]);
endmodule
module n1 (output logic [63:0] o);
  localparam type T = struct packed {
    logic [7:0] a;
    logic [3:0] b;
    logic [3:0] c;
  };
  localparam T P = '{a: 8'd1, b: 4'd2, c: 4'd3};
  child #(.it_t(T), .INT(P), .SECOND(P)) u (.o(o));
endmodule
module n2 (output logic [63:0] o);
  localparam type T = struct packed signed { logic [7:0] a; logic [7:0] b; };
  localparam T P = '{a: 8'd1, b: 8'd2};
  child #(.it_t(T), .INT(P)) u (.o(o));
endmodule
module n3 (output logic [63:0] o);
  localparam type T = struct packed { struct packed { logic [3:0] x; logic [3:0] y; } in; logic [7:0] b; };
  localparam T P = '{in: '{x: 4'd1, y: 4'd2}, b: 8'd3};
  child #(.it_t(T), .INT(P)) u (.o(o));
endmodule
module n4 (output logic [63:0] o);
  localparam type T = struct packed { logic [7:0] a; logic [7:0] b; };
  localparam T P [2] = '{'{a: 8'd1, b: 8'd2}, '{a: 8'd3, b: 8'd4}};
  arr #(.it_t(T), .A(P)) u (.o(o));
endmodule
module n5 (output logic [63:0] o);
  localparam type T = struct packed { logic [7:0] a; logic [7:0] b; };
  child #(.it_t(T), .INT('{a: 8'd9, b: 8'd8}), .SECOND('{default: '0})) u (.o(o));
endmodule
module top (output logic [63:0] o [5]);
  n1 a (.o(o[0]));
  n2 b (.o(o[1]));
  n3 c (.o(o[2]));
  n4 d (.o(o[3]));
  n5 e (.o(o[4]));
endmodule
