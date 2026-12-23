module dut(input int a, output int y);
  typedef struct packed { logic [1:0] p; logic [1:0] q; } s_t;
  typedef enum logic [1:0] { E0, E1, E2 } e_t;
  class K; int v; endclass
  function automatic int f(int x);
    s_t sa [2];
    e_t ea [3];
    K ka [2];
    int md [2][3];
    int aa [string];
    string sq [$];
    begin
      s_t sb [2];
      e_t eb [$];
      int mb [2][2];
      sb[0] = x;
      mb[0][0] = sb[0];
      eb.push_back(E1);
    end
    sa[0] = x;
    ea[0] = E2;
    md[1][2] = sa[0];
    aa["a"] = md[1][2];
    sq.push_back("s");
    return aa["a"];
  endfunction
  assign y = f(a);
endmodule
