// pass 784 grid D: c01 with the continuous assignment in a generate-for of three iterations
module top(output wire [7:0] out [3]);
  function [7:0] f(input [1:0] a);
    integer i; reg [7:0] acc;
    begin
      for (i = 0; i < 3; i = i + 1) begin acc = i + a; $display("x"); end
      f = acc;
    end
  endfunction
  for (genvar k = 0; k < 3; k++) begin : g
    assign out[k] = f(2'd1);
  end
endmodule
