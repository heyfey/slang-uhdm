// generate-scope fold, masked
module dut (output [31:0] y);
  function logic [3:0] f(input [7:0] d);
    return 8'd200;
  endfunction
  if (1) begin : g
    assign y = f(1);
  end
endmodule
