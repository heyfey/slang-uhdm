module m #(parameter bit [2:0] P = 3'b101)
  (output logic [2:0][1:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam L = 40'h100000000 + 40'd1;
    assign o[i] = L;
  end
endmodule
module top(output logic [2:0][1:0] o);
  m u (.o(o));
endmodule
