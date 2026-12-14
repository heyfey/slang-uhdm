module child #(parameter type it_t = struct packed { logic [3:0] a; logic [3:0] b; }, parameter it_t INT = '0) (output logic [3:0] o);
  assign o = '0;
endmodule
module top(output logic [3:0] o);
  child #(.INT('{a: 4'd5, b: 4'd6})) dut (.o(o));
endmodule
