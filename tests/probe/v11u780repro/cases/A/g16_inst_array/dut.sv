module leafm #(parameter type el_t = logic [2:0], parameter type arr_t = el_t [1:0]) (input logic [11:0] i, output logic [11:0] q);
  arr_t [1:0] m;
  assign m = i;
  assign q = m;
endmodule
module top(input logic [11:0] i, output logic [23:0] q);
  leafm #(.el_t(logic [1:0])) k [1:0] (.i(i), .q(q));
endmodule
