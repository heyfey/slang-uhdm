module top #(parameter int P = 9) (input logic [7:0] a, output logic [7:0] o);
  logic [7:0] m;
  assign m = ~a;
  function automatic logic [7:0] f(input logic [7:0] u); return u; endfunction
  if (1) begin : g
    wire [7:0] gl;
    assign gl = a;
    // the initializer below
    wire [7:0] w = $unsigned(a) ^ gl;
    assign o = w;
  end
endmodule
