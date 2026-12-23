module top(input logic [7:0] p_in, input logic [7:0] q_in, output logic [7:0] o);
  localparam int W = 8;
  function automatic logic [7:0] g(input logic [7:0] u, input logic [7:0] v);
    logic [7:0] t;
    logic [7:0] w;
    t = W'(u);
    w = 8'd5;
    return t ^ w;
  endfunction
  assign o = g(p_in, q_in);
endmodule
