module dut (output logic [1:0] o);
  typedef struct packed { logic x; logic y; } s_t;
  localparam s_t D = 2'b10;
  s_t arr [2];
  function automatic s_t f(input s_t a);
    return a;
  endfunction
  assign arr[0] = f(D);
  assign o = arr[0];
endmodule
