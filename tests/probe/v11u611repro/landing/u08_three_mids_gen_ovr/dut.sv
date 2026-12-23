module tap #(parameter type c_t = logic) (input c_t i, output c_t o);
  assign o = i;
endmodule
module mid #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [W:0] x, output logic [W:0] y);
  typedef struct packed { d_t a; logic b; } s_t;
  if (1) begin : g
    s_t v;
    assign v = x;
    tap #(.c_t(s_t)) u (.i(v), .o(y));
  end
endmodule
module dut (input logic [4:0] x, output logic [4:0] y, output logic [6:0] z, output logic [8:0] q);
  mid u (.x(x), .y(y));
  mid #(.W(6)) w (.x({2'b0, x}), .y(z));
  mid #(.W(8)) k (.x({4'b0, x}), .y(q));
endmodule
