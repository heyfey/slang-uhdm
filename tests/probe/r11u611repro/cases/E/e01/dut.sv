module dut #(parameter int W = 3) (input logic [W-1:0] x, output logic [W-1:0] y);
  typedef enum logic [W-1:0] { A = 3'd1, B = 3'd2 } e_t;
  assign y = e_t'(x);
endmodule
