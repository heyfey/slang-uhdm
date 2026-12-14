package p;
  typedef struct packed {
    logic [3:0][7:0] t;
    logic [15:0] b;
    int unsigned n;
  } s_t;
  localparam s_t C = '{t: 32'hA53CF00F, b: 16'h00A5, n: 8};
endpackage
module dut #(parameter p::s_t P = p::C) (output logic [7:0] o);
  assign o = P.t[1];
endmodule
