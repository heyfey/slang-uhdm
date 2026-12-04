// pass 573 verifier grid c16_unpacked_formal: select of an unpacked array formal under !=
module dut (output logic [31:0] o);
  localparam int SUB[4] = '{1, 2, 0, 0};
  function automatic int f(int a[4]);
    int acc = 0;
    for (int i = 0; i < 4; ++i) acc += (a[i] != 0) ? 1 : 0;
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
endmodule
