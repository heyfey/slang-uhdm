// loop function in a generate condition and a genscope assign
module dut (output [7:0] y);
  function logic [7:0] f(input [7:0] d);
    f = 8'd0;
    for (int i = 0; i < 3; i++) f = f + 8'd2;
  endfunction
  if (f(1) == 8'd6) begin : g
    assign y = f(1);
  end else begin : h
    assign y = 8'd0;
  end
endmodule
