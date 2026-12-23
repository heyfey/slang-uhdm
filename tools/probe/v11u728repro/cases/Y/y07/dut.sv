package p;
  typedef struct packed { logic [7:0] a; logic [3:0] b; int unsigned n; } s_t;
  localparam s_t C = '{a: 8'h5A, b: 4'h3, n: 4};
  function automatic s_t f(s_t c);
    f = c;
    f.b = c.b | 4'h8;
  endfunction
  localparam s_t D = f(C);
endpackage
module dut #(parameter p::s_t P = p::D) (output logic [7:0] o);
  assign o = P.a;
endmodule
module top (output logic [7:0] o [3]);
  for (genvar i = 0; i < 3; i++) begin : gl
    dut u (.o(o[i]));
  end
endmodule
