module top #(parameter logic [7:0] K = 8'h3) (input logic [7:0] a, input logic s, output logic [7:0] o);
  function automatic logic [7:0] f(input logic [7:0] u, input logic [7:0] v);
    return u & v;
  endfunction
  if (1) begin : g
    wire [7:0] gl;
    assign gl = a;
    wire [7:0] w0 = f(gl, a);
    wire [7:0] w1 = {gl[3:0], a[7:4]};
    wire [7:0] w2 = s ? gl : a;
    wire [7:0] w3 = gl + K;
    assign o = w0 ^ w1 ^ w2 ^ w3;
  end
endmodule
