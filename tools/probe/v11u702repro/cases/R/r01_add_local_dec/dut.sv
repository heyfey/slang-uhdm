module top(input logic [7:0] p_in, input logic [7:0] q_in, output logic [7:0] o);
  function automatic logic [7:0] g(input logic [7:0] u, input logic [7:0] v);
    logic [7:0] t;
    logic [7:0] w;
    logic [7:0] k = 8'd3;
    t = u + k;
    w = 8'd5;
    return t ^ w;
  endfunction
  assign o = g(p_in, q_in);
endmodule
