module m #(parameter bit [3:0] A = 4'd9, parameter bit [3:0] B = 4'd3)
  (output logic [1:0][31:0] o);
  for (genvar i = 0; i < 2; i++) begin : g
    localparam L = A === B;
    assign o[i] = L;
  end
endmodule
module top(output logic [1:0][31:0] o);
  m u (.o(o));
endmodule
