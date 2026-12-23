package p;
  typedef struct packed {
    logic [31:0] a;
    logic [15:0] b;
    int unsigned n;
  } s_t;
  function automatic s_t f(s_t c);
    f = c;
    f.b = c.b | 16'h1000;
  endfunction
endpackage
module dut (output logic [15:0] o);
  localparam p::s_t C2 = '{a: 32'h12345678, b: 16'h00A5, n: 8};
  localparam p::s_t L = p::f(C2);
  assign o = L.b;
endmodule
