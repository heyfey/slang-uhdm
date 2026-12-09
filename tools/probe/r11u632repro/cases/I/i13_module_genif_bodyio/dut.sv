module top #(parameter int WIDTH = 2) (input logic [WIDTH-1:0] a, output logic [WIDTH-1:0] y);
  if (WIDTH == 2) begin : g
    function automatic logic [WIDTH-1:0] f;
      input logic [WIDTH-1:0] bits;
      f = bits;
    endfunction
    assign y = f(a);
  end
endmodule
