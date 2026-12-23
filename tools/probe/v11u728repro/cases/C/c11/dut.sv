package p;
  typedef struct packed { logic [31:0] a; logic [3:0] b; int unsigned n; } s_t;
  localparam s_t C = '{a: 32'h5A, b: 4'h3, n: 4};
  function automatic s_t f(s_t c);
    f = c;
    f.b = c.b | 4'h8;
  endfunction
  localparam s_t D = f(C);
endpackage
module dut #(parameter p::s_t P = p::D) (output logic [3:0] o);
  assign o = P.b;
endmodule
module top (output logic [3:0] o [3]);
  dut a (.o(o[0]));
  dut b (.o(o[1]));
  dut #(.P(p::C)) c (.o(o[2]));
endmodule
