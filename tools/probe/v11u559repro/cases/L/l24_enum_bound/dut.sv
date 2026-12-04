// enum bound
module top(output wire [7:0] out);
  localparam int P = 3;
  function [7:0] f(input [1:0] a);
    typedef enum {E0, E1, E2, E3} e_t; integer i; reg [7:0] acc;
    begin
      for (i = 0; i < E3; i = i + 1) acc = i + a;
      f = acc;
    end
  endfunction
  assign out = f(2'd1);
endmodule
