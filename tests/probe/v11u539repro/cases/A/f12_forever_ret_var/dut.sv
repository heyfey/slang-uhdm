// forever with break writes the return variable
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    f = 8'd0;
    forever begin
      f = f + 8'd1;
      if (f == 8'd3) break;
    end
  endfunction
  assign y = f(1);
endmodule
