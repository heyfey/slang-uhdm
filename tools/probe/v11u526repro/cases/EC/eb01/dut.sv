// signed'() of sized literals with the top bit set, several widths
module top(output logic [7:0] o);
  typedef enum logic signed [7:0] { A = signed'(8'h80), B = signed'(3'b101), C = signed'(8'hFE), D = signed'(6'd33) } e_t;
  e_t e;
  assign e = B;
  assign o = e;
endmodule
