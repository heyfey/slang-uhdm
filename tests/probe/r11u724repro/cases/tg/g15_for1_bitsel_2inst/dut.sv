package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module sub #(parameter type T = logic [7:0]) (input logic [31:0] a, output logic [1:0] y);
  for (genvar i = 0; i < 1; i++) begin : g
    assign y[i] = T'(a);
  end
endmodule
module dut(input logic [31:0] a, output logic [1:0] y0, y1);
  sub #(.T(pk::s_t)) u0(.a(a), .y(y0));
  sub #(.T(pk::s_t)) u1(.a(a), .y(y1));
endmodule
