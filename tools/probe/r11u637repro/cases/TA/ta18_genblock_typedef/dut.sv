module leaf #(parameter type T = logic) (input T i, output logic [5:0] o);
  assign o = i;
endmodule
module hold #(parameter int W = 2) (input logic [W+1:0] i, output logic [W+1:0] o);
  if (W > 1) begin : g
    typedef struct packed { logic [W-1:0] a; } n_t;
    typedef struct packed { n_t a; logic [1:0] b; } s_t;
    leaf #(.T(s_t)) u (.i(i), .o(o));
  end
endmodule
module dut (input logic [5:0] i, output logic [5:0] o);
  hold #(.W(4)) h (.i(i), .o(o));
endmodule
