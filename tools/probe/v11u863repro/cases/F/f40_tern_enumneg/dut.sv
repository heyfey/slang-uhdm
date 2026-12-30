module mF_f40 (output logic [7:0] o);
  localparam C = 1;
  typedef enum int {NEG = -5, POS = 7} e_t;
  function automatic e_t g(); return NEG; endfunction
  localparam e_t P = g();
  logic [7:0] y;
  assign y = C ? P : 0;
  assign o = 8'd0;
endmodule
