module child #(parameter type it_t = logic, parameter int W = 1) (output logic [3:0] o);
  assign o = '0;
endmodule
module top(output logic [3:0] o);
  localparam type T = struct packed { logic [3:0] a; logic [3:0] b; };
  localparam T P = '{a: 4'd1, b: 4'd2};
  child #(.W($bits(T))) dut (.o(o));
endmodule
