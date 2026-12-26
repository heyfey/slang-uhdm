typedef enum logic [1:0] {A, B} e_t;
module top(input e_t p, output logic o);
  if (B == 1) begin : g
    assign o = p[0];
  end
endmodule
