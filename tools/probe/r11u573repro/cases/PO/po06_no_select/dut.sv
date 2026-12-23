// pass 573 grid PO/po06_no_select: control: no select at all
module dut (output logic [31:0] o, output logic [31:0] w);
  localparam bit [3:0][7:0] SUB = 32'h00000201;
  function automatic int f(bit [3:0][7:0] a);
    int acc = 0;
    for (int i = 0; i < 4; ++i) acc += ((i != 0) ? 1 : 0);
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
  assign v = '0;
  assign o = f(SUB);
  assign w = P;
endmodule
