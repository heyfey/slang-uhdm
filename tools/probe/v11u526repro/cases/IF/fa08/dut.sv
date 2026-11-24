// index expressions: arithmetic, a function call, and the select as a function argument
interface ifc; logic [3:0] d [4][2]; logic [3:0] y; modport r(input d, output y); endinterface
module rd(ifc.r p, input logic [1:0] s);
  function automatic logic [3:0] inv(logic [3:0] v); return ~v; endfunction
  always_comb begin
    p.y = '0;
    for (int w = 0; w < 2; w++) p.y = p.y ^ inv(p.d[w*2+1][w]) ^ p.d[s][s[0]];
  end
endmodule
module top(input logic [3:0] a, input logic [1:0] s, output logic [3:0] y);
  ifc i(); rd r(.p(i.r), .s(s));
  for (genvar g = 0; g < 4; g++) begin : gg
    assign i.d[g][0] = a ^ 4'(g); assign i.d[g][1] = a;
  end
  assign y = i.y;
endmodule
