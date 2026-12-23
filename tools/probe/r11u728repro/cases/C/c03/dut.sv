package p;
  typedef struct packed {
    logic [1:0][7:0] t;
    logic [15:0] b;
  } s_t;
  localparam s_t C = '{t: {8'hA5, 8'h3C}, b: 16'h00A5};
endpackage
module dut #(parameter p::s_t P = p::C) (output logic [7:0] o);
  assign o = P.t[1];
endmodule
