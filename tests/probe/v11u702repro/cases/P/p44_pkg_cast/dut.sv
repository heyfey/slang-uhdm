package pq;
  function automatic logic [7:0] g(input logic [7:0] u, input logic [7:0] v);
    logic [7:0] t;
    logic [7:0] w;
    t = 8'(u) + 8'h0;
    w = 8'd5;
    return t ^ w;
  endfunction
endpackage
module top(input logic [7:0] p_in, input logic [7:0] q_in, output logic [7:0] o);
  assign o = pq::g(p_in, q_in);
endmodule
