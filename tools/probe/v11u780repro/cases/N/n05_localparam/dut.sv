module leafm #(parameter type el_t = logic [2:0], parameter type arr_t = el_t [1:0]) (input logic [11:0] i, output logic [11:0] q);
  localparam arr_t [1:0] L = '1;
  assign q = i ^ L;
endmodule
module top(input logic [11:0] i, output logic [11:0] q);
  leafm #(.el_t(logic [1:0])) k (.i(i), .q(q));
endmodule
