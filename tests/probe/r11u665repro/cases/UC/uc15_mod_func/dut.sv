module dut (output logic [63:0] o);
  typedef union packed { logic [7:0] value; } u_t;
  wire [7:0] a = 8'hAC;
  function automatic logic [63:0] f(logic [7:0] x); return u_t'(x); endfunction
  assign o = f(a);
endmodule
