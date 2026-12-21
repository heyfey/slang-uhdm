package pk;
  parameter logic [1:0] SD = 2'd1;
  parameter logic [3:0] SO = 4'o11;
endpackage
module top(input logic clk, output logic [3:0] o, output logic [3:0] p);
  always_ff @(posedge clk) begin
    o <= pk::SD;
    p <= pk::SO;
  end
endmodule
