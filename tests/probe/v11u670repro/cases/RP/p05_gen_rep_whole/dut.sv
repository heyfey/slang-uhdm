module top(input logic [3:0] c, output logic [7:0] o);
  for (genvar i = 0; i < 4; i++) begin : g
    assign o = {2{c}};
  end
endmodule
