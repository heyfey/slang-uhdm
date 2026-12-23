package ep;
  typedef logic [1:0] two_t;
endpackage
package sp;
  typedef struct packed {
    ep::two_t [1:0][2:0] d;
  } s_t;
endpackage
module dut (input logic [11:0] d_i, output sp::s_t s_o);
  assign s_o = d_i;
endmodule
