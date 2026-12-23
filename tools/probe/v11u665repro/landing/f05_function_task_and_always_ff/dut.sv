module top(input logic clk, output logic [7:0] o);
  reg [7:0] m [4];
  function automatic logic [7:0] f();
    logic [7:0] s;
    s = 8'd0;
    foreach (m[i]) s = s + m[i];
    return s;
  endfunction
  always_ff @(posedge clk) begin
    foreach (m[i]) m[i] <= 8'd3;
  end
  assign o = f();
endmodule
