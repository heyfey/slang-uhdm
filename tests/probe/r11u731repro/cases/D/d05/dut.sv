module child #(parameter type it_t = logic, parameter it_t INT = '0) (output logic [3:0] o);
  assign o = '0;
endmodule
module top #(parameter type T = struct packed { logic [3:0] a; logic [3:0] b; }) (output logic [3:0] o);
  localparam T P = '{a: 4'd1, b: 4'd2};
  child #(.it_t(T), .INT(P)) dut (.o(o));
endmodule
