module sub #(parameter integer N = 2) (output logic [31:0] o);
  if (1) begin : G
    localparam integer X = (N == 2) ? N - 1 : 5;
    assign o = X;
  end
endmodule

module top(output logic [31:0] o);
  sub u0(.o(o));
endmodule
