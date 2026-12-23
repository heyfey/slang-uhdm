module top(input logic clk, input logic rst, output logic [3:0] o);
  let A = 1;
  always_ff @(posedge clk) begin
    if (rst) o <= A;
    else o <= o + A;
  end
endmodule
