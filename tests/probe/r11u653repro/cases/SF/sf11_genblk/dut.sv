module top(output logic [3:0] w);
  typedef enum logic [1:0] { A, B } e_t;
  if (1) begin : g
    assign w[1:0] = B;
  end
endmodule
