module top #(parameter logic [7:0] P = 8'd3) (input logic [7:0] p_in, input logic [7:0] q_in, output logic [7:0] o, output logic [7:0] o2);
  localparam logic [7:0] LP = 8'd4;
  function automatic logic [7:0] g(input logic [7:0] u, input logic [7:0] v);
    logic [7:0] t;
    logic [7:0] w;
    t = u | v;
    w = 8'd5;
    return t ^ w;
  endfunction
  function automatic logic [7:0] k(input logic [7:0] a); return g(a, a); endfunction
  assign o = k(8'd3);
  assign o2 = 8'd0;
endmodule
