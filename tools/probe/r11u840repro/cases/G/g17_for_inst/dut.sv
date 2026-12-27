module sub #(parameter int W = 1) (output logic [31:0] y);
  logic [W:0] b;
  assign y = $bits(b)'(W);
endmodule
module top(output logic [63:0] o);
  logic [1:0][31:0] a;
  for (genvar i = 0; i < 2; i++) begin
    sub #(.W(i)) u (.y(a[i]));
  end
  assign o = a;
endmodule
