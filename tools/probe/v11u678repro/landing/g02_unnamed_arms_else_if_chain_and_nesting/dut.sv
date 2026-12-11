module m #(parameter P = 0)(input logic i, output logic o, output logic q);
  if (P == 0) begin
    assign o = i;
    assign q = 1'b0;
  end else if (P == 1) begin
    assign o = ~i;
    assign q = 1'b1;
  end else begin
    if (P == 2) begin
      if (1) begin : inner
        assign o = i & i;
      end
      wire s2;
      assign s2 = i;
    end else begin
      assign o = 1'b0;
    end
    logic k;
    assign k = ~i;
    assign q = k;
  end
endmodule
module top(input logic i, output logic [3:0] o, output logic [3:0] q);
  m #(.P(0)) u0(.i(i), .o(o[0]), .q(q[0]));
  m #(.P(1)) u1(.i(i), .o(o[1]), .q(q[1]));
  m #(.P(2)) u2(.i(i), .o(o[2]), .q(q[2]));
  m #(.P(3)) u3(.i(i), .o(o[3]), .q(q[3]));
endmodule
