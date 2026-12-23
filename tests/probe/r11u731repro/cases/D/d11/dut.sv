module child #(parameter type it_t = logic, parameter it_t INT = '0) (output logic [3:0] o);
  assign o = INT.a;
endmodule
module mid #(parameter type mt = logic, parameter mt MI = '0) (output logic [3:0] o);
  child #(.it_t(mt), .INT(MI)) dut (.o(o));
endmodule
module top(output logic [3:0] o);
  localparam type T = struct packed { logic [3:0] a; logic [3:0] b; };
  localparam T P = '{a: 4'd1, b: 4'd2};
  mid #(.mt(T), .MI(P)) m (.o(o));
endmodule
