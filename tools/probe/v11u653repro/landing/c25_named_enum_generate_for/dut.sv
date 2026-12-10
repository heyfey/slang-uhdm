module top(output logic [7:0] o);
  typedef enum logic [1:0] {A = 2'd1, B = 2'd2} e_t;
  logic [7:0] x;
  for (genvar i = 0; i < 3; i++) begin : g
    assign x[i] = A;
  end
  assign o = x;
endmodule
