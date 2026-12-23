package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}};
endpackage
module c #(parameter p::s_t Y [2] = p::CC) (output [7:0] o);
  assign o = Y[0].b;
endmodule
module dut (output [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : g
    c u (.o(o[i]));
  end
endmodule
