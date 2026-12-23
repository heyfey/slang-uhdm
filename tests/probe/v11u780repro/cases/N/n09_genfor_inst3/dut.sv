module leafm #(parameter type el_t = logic [2:0], parameter type arr_t = el_t [1:0]) (input logic [11:0] i, output logic [11:0] q);
  arr_t [1:0] m;
  assign m = i;
  assign q = m;
endmodule
module top(input logic [11:0] i, output logic [35:0] q);
  for (genvar g = 0; g < 3; g++) begin : gl
    leafm #(.el_t(logic [1:0])) k (.i(i), .q(q[g*12 +: 12]));
  end
endmodule
