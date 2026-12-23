package p;
  typedef logic [1:0] v_t;
  typedef v_t [1:0] u_t;
endpackage

module top (input logic [3:0] i, output logic o);
  if (1) begin : g
    p::u_t x;
    assign o = x[0];
  end
endmodule
