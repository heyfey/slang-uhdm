package p;
  typedef struct packed {
    logic [15:0][63:0] A;
    int unsigned N;
  } s_t;
  localparam s_t P = '{
    A: 1024'({32'h1, 32'h2}),
    N: 3
  };
endpackage
module dut (output logic [63:0] o);
  assign o = p::P.N;
endmodule
