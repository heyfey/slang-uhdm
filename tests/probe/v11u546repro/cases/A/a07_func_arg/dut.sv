module dut(input clk, input [7:0] d, output [7:0] q);
  function automatic [7:0] f(input [7:0] x); f = x + 8'd1; endfunction
  if (1) begin : g
    reg [7:0] r;
    always @(posedge clk) r <= d;
    assign q = f(r);
  end
endmodule
