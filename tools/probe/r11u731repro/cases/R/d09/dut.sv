module child #(parameter type it_t = logic, parameter it_t INT = '0) (output logic [3:0] o);
  assign o = '0;
endmodule
module top(output logic [3:0] o);
  localparam type T = union packed { logic [3:0] a; logic [3:0] b; };
  localparam T P = 4'd3;
  child #(.it_t(T), .INT(P)) dut (.o(o));
endmodule
