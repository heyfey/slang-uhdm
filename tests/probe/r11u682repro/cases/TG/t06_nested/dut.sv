module top(input logic [1:0] a, output logic [1:0] o);
  typedef logic [1:0] t;
  for (genvar i = 0; i < 2; i++) begin : g
    if (1) begin : h
      t w [2];
    end
  end
  assign o = a;
endmodule
