// pass 573 verifier grid c15_struct_member: select of a struct formal's member under !=
module dut (output logic [31:0] o);
  typedef struct packed { bit [3:0][7:0] v; } s_t;
  localparam s_t SUB = '{v: 32'h00000201};
  function automatic int f(s_t a);
    int acc = 0;
    for (int i = 0; i < 4; ++i) acc += (a.v[i] != 0) ? 1 : 0;
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
endmodule
