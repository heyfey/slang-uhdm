// pass 573 verifier grid d14_const_partsel: constant part-selects of a flat formal under !=
module dut (output logic [31:0] o);
  localparam bit [31:0] SUB = 513;
  function automatic int f(bit [31:0] a);
    int acc = 0;
    acc = 32'(a[7:0] != 0) + 32'(a[15:8] != 0) + 1;
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
endmodule
