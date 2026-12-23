// § selLhsRootWrite559's abstention: a select write whose right-hand side
// reads a select of an unvalued formal stops Surelog's run, so the second
// loop's `int y = 0` and `int k = 3` are not stamped (uhdm2rtlil
// func_table_index_var_select's shape).
module top(input logic [7:0] s, output logic [7:0] o);
  typedef logic [1:0][3:0] pl_t;
  function automatic pl_t f(pl_t st);
    pl_t c;
    pl_t r;
    for (int x = 0; x < 2; x++)
      c[x] = st[x] ^ st[1];
    for (int y = 0; y < 2; y++) begin
      int k;
      k = 3;
      r[y] = c[y] ^ k;
    end
    return r;
  endfunction
  assign o = f(s);
endmodule
