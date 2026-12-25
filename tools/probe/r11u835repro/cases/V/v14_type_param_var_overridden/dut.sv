module child #(parameter type t_t = logic [3:0])
              (input logic [5:0] t, output logic [5:0] y);
  t_t x = 8'h42;
  assign y = x ^ t;
endmodule
module top(input logic [5:0] t, output logic [5:0] y);
  child #(.t_t(logic [5:0])) u (.t(t), .y(y));
endmodule
