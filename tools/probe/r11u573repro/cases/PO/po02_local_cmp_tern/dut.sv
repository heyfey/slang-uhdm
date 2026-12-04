// pass 573 grid PO/po02_local_cmp_tern: a select of a function local under a comparison
module dut (output logic [31:0] o, output logic [31:0] w);
  localparam bit [3:0][7:0] SUB = 32'h00000201;
  function automatic int f(bit [3:0][7:0] a);
    bit [3:0][7:0] loc;
    int acc = 0;
    loc = a;
    for (int i = 0; i < 4; ++i) acc += ((loc[i] != 0) ? 1 : 0);
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
  assign v = '0;
  assign o = f(SUB);
  assign w = P;
endmodule
