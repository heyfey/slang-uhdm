module dut (input logic [15:0] a, output logic [63:0] o);
  typedef logic [15:0] w_t;
  typedef w_t [1:0] p_t;
  p_t [1:0][0:0] x;
  always_comb begin
    x[0][0] = {a, a};
    x[1][0] = {a, a};
  end
  assign o = x;
endmodule
