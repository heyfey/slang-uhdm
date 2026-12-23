package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [3:0] SO = 4'o11;
endpackage
module top(input logic clk, output logic [3:0] o);
  always_ff @(posedge clk) begin
    automatic logic [3:0] v = pk::SD;
    o <= v + pk::SO;
  end
endmodule
