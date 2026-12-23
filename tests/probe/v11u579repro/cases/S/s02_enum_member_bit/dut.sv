package pk;
  typedef enum logic [3:0] { RED = 4'd5, GREEN = 4'd10 } col_t;
  typedef struct packed { col_t C; logic [7:0] T; } cfg_t;
endpackage
module dut import pk::*; #(parameter cfg_t P = '{C: GREEN, T: 8'd5}) (output logic o);
  assign o = P.C[1];
endmodule
