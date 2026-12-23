module arr #(parameter type it_t = logic) (output logic [7:0] o);
  assign o = 8'(0);
endmodule
module top(output logic [7:0] o);
  localparam type T = struct packed { logic [7:0] a; logic [7:0] b; };
  localparam T P = '{a: 8'd1, b: 8'd2};
  localparam T Q [2] = '{'{a: 8'd1, b: 8'd2}, '{a: 8'd3, b: 8'd4}};
  arr #(.it_t(T)) u (.o(o));
endmodule
