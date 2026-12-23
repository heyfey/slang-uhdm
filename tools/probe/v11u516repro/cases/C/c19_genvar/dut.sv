module dut(input [7:0] a, output [7:0] y [2]);
  function [7:0] f(input [31:0] index);
    f = index[7:0] + 8'd1;
  endfunction
  for (genvar g = 0; g < 2; g++) begin : gl
    assign y[g] = f(1) ^ g;
  end
endmodule
