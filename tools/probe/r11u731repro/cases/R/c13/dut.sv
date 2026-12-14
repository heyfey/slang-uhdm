module child #(parameter type it_t = logic) (output logic [3:0] o);
  assign o = '0;
endmodule
module top(output logic [3:0] o);
  localparam type T = struct packed { logic [3:0] a; logic [3:0] b; };
  localparam T P = '{a: 4'd1, b: 4'd2};
  child #(.it_t(T)) dut (.o(o));
  child #(.it_t(T)) dut2 (.o());
  child #(.it_t(T)) dut3 (.o());
endmodule
