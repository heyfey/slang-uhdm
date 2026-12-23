module top(input logic [7:0] p_in, input logic [7:0] q_in, output logic [7:0] o);
  function automatic logic [7:0] g(input logic [7:0] u, input logic [7:0] v);
    logic [7:0] t;
    logic [7:0] w;
    t = u[3:0] != 4'h0 ? 8'h1 : 8'h2;
    w = 8'd5;
    return t ^ w;
  endfunction
  assign o = g(p_in, q_in);
endmodule
