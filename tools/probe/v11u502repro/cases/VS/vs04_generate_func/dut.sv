// v11u502 VS: a non-ANSI function in a generate-if and a generate-for scope.
module top(input [3:0] a, output [3:0] y, output [3:0] z);
  if (1) begin : g
    function [3:0] f;
      input [3:0] x;
      reg [3:0] t [0:1];
      begin t[0] = x; f = t[0]; end
    endfunction
    assign y = f(a);
  end
  for (genvar i = 0; i < 2; i++) begin : l
    function [3:0] h;
      input [3:0] x;
      logic [3:0] w = 4'd1;
      begin h = x ^ w; end
    endfunction
    if (i == 0) begin : u
      assign z = h(a);
    end
  end
endmodule
