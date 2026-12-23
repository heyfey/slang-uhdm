module top #(parameter int WIDTH = 8)(input logic [WIDTH-1:0] a, output logic [WIDTH-1:0] y);
  function automatic logic [WIDTH-1:0] f(logic [WIDTH-1:0] x);
    localparam bit [WIDTH-1:0] MAX_VALUE = '1;
    return (x == MAX_VALUE) ? '0 : x + 1;
  endfunction
  assign y = f(a);
endmodule
