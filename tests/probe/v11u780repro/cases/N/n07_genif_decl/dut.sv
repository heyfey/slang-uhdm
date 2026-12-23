module leafm #(parameter type el_t = logic [2:0], parameter type arr_t = el_t [1:0]) (input logic [11:0] i, output logic [11:0] q);
  if (1) begin : gb
    arr_t [1:0] m;
    assign m = i;
    assign q = m;
  end
endmodule
module top(input logic [11:0] i, output logic [11:0] q);
  leafm #(.el_t(logic [1:0])) k (.i(i), .q(q));
endmodule
