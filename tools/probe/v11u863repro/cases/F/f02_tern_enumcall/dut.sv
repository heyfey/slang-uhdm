module mF_f02 (output logic [7:0] o);
  localparam C = 1;
  typedef enum {X = 5, Y = 6} e_t;
  function automatic e_t g(); return Y; endfunction
  localparam e_t P = g();
  logic [7:0] y;
  assign y = C ? P : 0;
  assign o = 8'd0;
endmodule
