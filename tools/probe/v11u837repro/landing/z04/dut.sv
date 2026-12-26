// untyped parameters: the written default against the value an instance gives
module leaf #(parameter A = 4, parameter B = 8'h3c, parameter C = "ab",
              parameter D = 1.5, parameter E = -3, parameter F = 4'sd2,
              parameter G = A + 1, parameter H = '1, parameter signed I = 5,
              parameter [3:0] J = 9)
             (output logic [31:0] o);
  assign o = A + B + E + F + G + I + J;
endmodule
module top #(parameter TP = 12, parameter int TI = 7)
            (output logic [31:0] o0, o1, o2, o3, o4, o5);
  localparam LP = 16'habcd;
  leaf u0 (.o(o0));
  leaf #(.A(40'h12_3456_789a), .B(3), .C("wxyz"), .D(2)) u1 (.o(o1));
  leaf #(.A(TP), .B(TI), .E(LP), .F(-1)) u2 (.o(o2));
  leaf #(.A("s"), .C(5), .D(3.25), .H(8'd7), .I(-9), .J(2)) u3 (.o(o3));
  for (genvar g = 0; g < 2; g++) begin : gb
    logic [31:0] w;
    leaf #(.A(g), .G(g + TP)) ug (.o(w));
  end
  leaf u4 (.o(o4));
  defparam u4.A = 77;
  leaf #(3, 4) u5 (.o(o5));
endmodule
