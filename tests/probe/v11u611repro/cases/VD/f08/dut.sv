module tap #(parameter type c_t = logic) (input c_t i, output c_t o);
  assign o = i;
endmodule
module tap2 #(parameter type c_t = struct packed { logic [1:0] q; }) (input c_t i, output c_t o);
  assign o = i;
endmodule
module mid #(parameter int W = 4, parameter type d_t = logic [W-1:0]) (input logic [9:0] x);
  typedef struct packed { d_t a; logic b; } s_t;
  if (1) begin : gv
    s_t vv;
    assign vv = x;
    tap #(.c_t(s_t)) ur0 (.i(x), .o());
  end
endmodule
module top2 (input logic [9:0] x);
  mid u (.x(x));
  mid w (.x(x));
endmodule
module dut (input logic [9:0] x);
  top2 t (.x(x));
endmodule
