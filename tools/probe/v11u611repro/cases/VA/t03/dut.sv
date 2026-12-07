module gc #(parameter int W = 4, parameter type d_t = logic [W-1:0], parameter type b_t = struct packed { d_t a; logic b; }) (input b_t x, output b_t y);
  assign y = x;
endmodule
module sub #(parameter int W = 4, parameter type d_t = logic [W-1:0], parameter type b_t = struct packed { d_t a; logic b; }) (input b_t x, output b_t y);
  gc #(.W(W), .d_t(d_t), .b_t(b_t)) g (.x(x), .y(y));
endmodule
module dut (input logic [4:0] x, output logic [4:0] y);
  sub u (.x(x), .y(y));
endmodule
