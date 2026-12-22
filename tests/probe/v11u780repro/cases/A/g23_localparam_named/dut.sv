module leafm #(parameter type el_t = logic [2:0], localparam type arr_t = el_t [1:0]) (input logic [11:0] i, output logic [11:0] q);
  arr_t [1:0] m;
  logic [11:0] n;
  assign m = i;
  assign n = m;
  assign q = n;
endmodule
module top(input logic [11:0] i, output logic [11:0] q, output logic [11:0] r);
  leafm #(.el_t(logic [1:0])) k (.i(i), .q(q));
  leafm l (.i(i), .q(r));
endmodule
