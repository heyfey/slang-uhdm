module top(input logic [7:0] d, output logic [7:0] q);
  typedef logic [3:0] a_t;
  if (1) begin : g
    typedef a_t [1:0] b_t;
    b_t x;
    assign x = d;
    assign q = x;
  end
endmodule
