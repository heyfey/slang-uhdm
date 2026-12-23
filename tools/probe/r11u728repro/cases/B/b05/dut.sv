package p;
  typedef struct packed {
    logic [31:0] a;
    logic [15:0] b;
    int unsigned n;
  } s_t;
  localparam int K = 5;
  function automatic s_t g(int k);
    g = '0;
    g.n = k;
  endfunction
  localparam s_t D = g(5);
endpackage
module dut #(parameter p::s_t P = p::D) (output logic [15:0] o);
  assign o = P.b;
endmodule
