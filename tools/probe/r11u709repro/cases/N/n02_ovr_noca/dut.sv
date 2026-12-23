module gc #(parameter int W = 4, parameter type d_t = logic [W-1:0], parameter type b_t = struct packed { d_t a; logic b; }) (input b_t x, output logic o);
  assign o = x[0];
endmodule
module dut (input logic [5:0] x, output logic o);
  gc #(.b_t(logic [5:0])) g (.x(x), .o(o));
endmodule
