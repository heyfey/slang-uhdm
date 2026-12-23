module sub #(parameter int W = 2) (output logic [4*(2**W)-1:0] o);
  typedef logic [3:0] ent_t;
  typedef ent_t [2**W-1:0] map_t;
  localparam map_t P = '1;
  assign o = P;
endmodule
module dut (output logic [15:0] a, output logic [31:0] b);
  sub #(.W(2)) u1 (.o(a));
  sub #(.W(3)) u2 (.o(b));
endmodule
