module top #(parameter int WIDTH = 2) (input logic [WIDTH-1:0] a, output logic [WIDTH-1:0] y);
  if (WIDTH == 2) begin : g
    function automatic logic [WIDTH-1:0] f(logic [WIDTH-1:0] x, logic [WIDTH:0] z);
      return x ^ z[WIDTH-1:0];
    endfunction
    assign y = f(a, {1'b0, a});
  end
endmodule
