module gc #(parameter int W = 4, parameter type d_t = logic [W-1:0], parameter type b_t = struct packed { d_t a; logic b; }) (input b_t x, output b_t y);
  assign y = x;
endmodule
module dut (input logic [5:0] x, output logic [5:0] y, output logic [4:0] z);
  gc #(.b_t(logic [5:0])) g (.x(x), .y(y));
  if (1) begin : q
    gc g0 (.x(x[4:0]), .y(z));
  end
endmodule
