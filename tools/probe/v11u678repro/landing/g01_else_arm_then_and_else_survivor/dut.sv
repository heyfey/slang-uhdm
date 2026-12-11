module m #(parameter A = 0, parameter B = 1)(input logic i, output logic o, output logic p);
  if (A) begin : ga
    assign o = i;
    assign p = 1'b0;
  end else begin : gb
    if (B) begin : t
      assign o = ~i;
    end else begin : e
      assign o = 1'b1;
    end
    wire s;
    assign s = i;
    assign p = s;
  end
endmodule
module top(input logic i, output logic [2:0] o, output logic [2:0] p);
  m u0(.i(i), .o(o[0]), .p(p[0]));
  m #(.B(0)) u1(.i(i), .o(o[1]), .p(p[1]));
  m #(.A(1)) u2(.i(i), .o(o[2]), .p(p[2]));
endmodule
