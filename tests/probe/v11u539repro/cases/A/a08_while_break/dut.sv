// while(1) with break writes a local read after
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    logic [7:0] t;
    t = 8'd0;
    while (1) begin t = t + 8'd1; if (t == 8'd4) break; end
    return t;
  endfunction
  assign y = f(1);
endmodule
