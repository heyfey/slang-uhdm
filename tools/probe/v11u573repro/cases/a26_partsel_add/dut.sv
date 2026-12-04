// pass 573 verifier grid a26_partsel_add: indexed part-select of a formal in a plain add (control: old model folds)
module dut (output logic [31:0] o);
  localparam bit [31:0] SUB = 32'h00000201;
  function automatic int f(bit [31:0] a);
    int acc = 0;
    for (int i = 0; i < 4; ++i) acc += 32'(a[i*8 +: 8]);
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
  assign v = '0;
  assign o = 32'(P);
endmodule
