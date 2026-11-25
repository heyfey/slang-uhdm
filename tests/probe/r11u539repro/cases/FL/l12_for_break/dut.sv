// a loop that breaks after two iterations
module dut (output [15:0] y);
  function automatic [15:0] f(input [3:0] n);
    f = 0;
    for (int k = 0; k < 8; k++) begin
      if (k == 2) break;
      f = f + 16'd5;
    end
  endfunction
  assign y = f(4'd0);
endmodule
