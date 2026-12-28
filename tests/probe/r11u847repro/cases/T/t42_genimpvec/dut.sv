package pk;
  typedef logic [3:0] t_t;
endpackage

module top import pk::*; (input logic [2:0] d, output logic [2:0] q);
  for (genvar i = 0; i < 3; i++) begin : g
    t_t v;
    assign v = d[i];
    assign q[i] = v;
  end
endmodule
