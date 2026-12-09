module top #(parameter int WIDTH = 2) (input logic [WIDTH-1:0] a, output logic [WIDTH-1:0] y);
  for (genvar k = 0; k < 1; k++) begin : g
    function automatic logic [WIDTH-1:0] f(logic [WIDTH-1:0] bits);
      return bits;
    endfunction
    assign y = f(a);
  end
endmodule
