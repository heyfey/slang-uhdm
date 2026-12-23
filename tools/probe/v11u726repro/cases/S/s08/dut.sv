module m #(parameter bit [3:0] A = 4'd9, parameter bit [3:0] B = 4'd3)
  (output logic [2:0][31:0] o);
  for (genvar i = 0; i < 3; i++) begin : g
    localparam L = A + B + i;
    assign o[i] = L;
  end
endmodule
module top(output logic [2:0][31:0] o0, o1, o2, o3, o4);
  m u0 (.o(o0));
  m #(.A(4'd1)) u1 (.o(o1));
  m #(.B(4'hF)) u2 (.o(o2));
  m u3 (.o(o3));
  m #(.A(4'd7), .B(4'd7)) u4 (.o(o4));
endmodule
