package p;
  typedef struct packed { logic [7:0] a; logic [7:0] b; } s_t;
  parameter s_t CC [2] = '{'{a: 8'h1, b: 8'h2}, '{a: 8'h3, b: 8'h4}};
endpackage
module c #(parameter p::s_t Y [2] = p::CC) (output [7:0] o);
  assign o = Y[1].a;
endmodule
module dut #(parameter bit EN = 1) (output [7:0] o);
  if (EN) begin : g
    c u (.o(o));
  end
endmodule
