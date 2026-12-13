package q;
  localparam int P = 5;
endpackage
interface ifc #(parameter int W = 4);
  localparam int L = 2;
  function int fl(); fl = L; endfunction
  function int fq(); fq = q::P; endfunction
  int v;
  assign v = fl() + fq();
endinterface
module m #(parameter int R = 5, parameter logic [7:0] B = 8'h11) (output int a, output logic [7:0] b, output int g [2]);
  localparam int LP = 9;
  function int f(); f = R; endfunction
  function logic [7:0] fb(); fb = B; endfunction
  function int flp(); flp = LP; endfunction
  function int fq(); fq = q::P; endfunction
  assign a = f() + flp();
  assign b = fb();
  for (genvar i = 0; i < 2; i++) begin : gi
    localparam int GL = i + 1;
    function int fg(); fg = GL; endfunction
    assign g[i] = fg() + fq();
  end
endmodule
module dut (output int a0, a1, a2, output logic [7:0] b0, b1, b2, output int g0 [2], g1 [2], g2 [2], output int iv);
  m u0 (.a(a0), .b(b0), .g(g0));
  m u1 (.a(a1), .b(b1), .g(g1));
  m #(.B(8'h22)) u2 (.a(a2), .b(b2), .g(g2));
  ifc i0 ();
  assign iv = i0.v;
endmodule
