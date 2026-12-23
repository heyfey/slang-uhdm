module m #(parameter bit [3:0] A = 4'd9, parameter bit [3:0] B = 4'd3)
  (output logic [31:0] o, p);
  if (1) begin : gi
    localparam L = A + B;
    assign o = L;
    begin : nb
      localparam M = A - B;
      assign p = M;
    end
  end
endmodule
module top(output logic [31:0] o0, p0, o1, p1, o2, p2);
  m u0 (.o(o0), .p(p0));
  m #(.A(4'd2)) u1 (.o(o1), .p(p1));
  m #(.B(4'd1)) u2 (.o(o2), .p(p2));
endmodule
