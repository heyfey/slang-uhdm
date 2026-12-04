// pass 573 grid PO/po04_formal_plain_add: control: a select of the formal in a plain add
module dut (output logic [31:0] o, output logic [31:0] w);
  localparam bit [3:0][7:0] SUB = 32'h00000201;
  function automatic int f(bit [3:0][7:0] a);
    int acc = 0;
    for (int i = 0; i < 4; ++i) acc += 32'(a[i]);
    return acc;
  endfunction
  localparam int P = f(SUB);
  logic [P-1:0] v;
  assign v = '0;
  assign o = f(SUB);
  assign w = P;
endmodule
