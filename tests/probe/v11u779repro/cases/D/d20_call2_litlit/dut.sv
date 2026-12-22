// § userCallArgRaises779v
module top #(parameter A = 8'h3c, parameter B = 8'h0f, parameter logic [7:0] C = 8'h0f) (input logic [7:0] x, output logic [7:0] o);
  localparam L = 8'h0f;
  function automatic logic [7:0] g(input logic [7:0] v);
    return v + 8'd1;
  endfunction
  function automatic logic [7:0] k(input logic [7:0] v);
    return v;
  endfunction
  function automatic logic [7:0] h(input logic [7:0] u, input logic [7:0] v);
    return u & v;
  endfunction
  assign o = (h(8'd3, 8'd5) ^ A[1]) | x[0];
endmodule
