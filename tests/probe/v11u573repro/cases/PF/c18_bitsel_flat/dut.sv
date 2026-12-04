// pass 573 verifier grid c18_bitsel_flat: bit-select of a 1-D formal under !=
module dut (output logic [31:0] o);
  localparam bit [7:0] SUB = 8'b00000110;
  function automatic int f(bit [7:0] a);
    int acc = 0;
    for (int i = 0; i < 4; ++i) acc += (a[i] != 0) ? 1 : 0;
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
endmodule
