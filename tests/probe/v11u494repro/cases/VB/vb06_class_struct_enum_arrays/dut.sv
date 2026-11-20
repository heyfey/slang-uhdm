package pk;
  typedef enum logic [1:0] { A, B, C } e_t;
  typedef struct packed { e_t e; logic [5:0] d; } s_t;
  class K; int v; endclass
  class H;
    function automatic int f(int x);
      K ka [2];
      e_t ea [2];
      s_t sa [$];
      K kq [$];
      begin
        K kb [2];
        e_t eb [2];
        s_t sb;
        kb[0] = new;
        eb[0] = B;
        sb.d = x;
        sa.push_back(sb);
      end
      ka[0] = new;
      ea[0] = C;
      return sa[0].d;
    endfunction
  endclass
endpackage
module dut(input int a, output int y);
  pk::H h;
  int z;
  initial begin
    h = new;
    z = h.f(a);
  end
  assign y = z;
endmodule
