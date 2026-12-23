module top(input logic [7:0] p_in, input logic [7:0] q_in, output logic [7:0] o);
  function automatic logic [7:0] g(input logic [7:0] u, input logic [7:0] v);
    logic [3:0] t = u[3:0] & v[7:4];
    logic [7:0] w = 8'd5;
    return {4'h0, t} ^ w;
  endfunction
  assign o = g(p_in, q_in);
endmodule
