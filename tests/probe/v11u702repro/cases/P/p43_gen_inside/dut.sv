module leaf #(parameter int K = 1) (input logic [7:0] p_in, input logic [7:0] q_in, output logic [7:0] o);
  function automatic logic [7:0] g(input logic [7:0] u, input logic [7:0] v);
    logic [7:0] t;
    logic [7:0] w;
    t = u inside {8'd3};
    w = 8'd5;
    return t ^ w;
  endfunction
  assign o = g(p_in, q_in);
endmodule
module top(input logic [7:0] a, input logic [7:0] b, output logic [7:0] y [5]);
  leaf u0 (.p_in(a), .q_in(b), .o(y[0]));
  leaf #(.K(2)) u1 (.p_in(b), .q_in(a), .o(y[1]));
  for (genvar i = 0; i < 2; i++) begin : gf
    leaf #(.K(i)) ui (.p_in(a), .q_in(b), .o(y[2 + i]));
  end
  if (1) begin : gi
    leaf ug (.p_in(a), .q_in(b), .o(y[4]));
  end
endmodule
