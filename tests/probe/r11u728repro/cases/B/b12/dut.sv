package p;
  typedef struct packed {
    logic [31:0] a;
    logic [15:0] b;
    int unsigned n;
  } s_t;
  localparam s_t C = '{a: 32'h12345678, b: 16'h00A5, n: 8};
  function automatic s_t f(s_t c);
    f = c;
    f.a = 32'h1;
  endfunction
  localparam s_t D = f(C);
endpackage
module dut #(parameter p::s_t P = p::D) (output logic [15:0] o);
  assign o = P.b;
endmodule
