package pk;
  typedef struct packed { logic [3:0] a; logic [3:0] b; } s_t;
endpackage
module c #(parameter type T = pk::s_t, parameter T X = '{a: 4'h1, b: 4'h2}) (output logic o);
  assign o = ^X;
endmodule
module dut (output logic [2:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    c u (.o(o[i]));
  end
endmodule
