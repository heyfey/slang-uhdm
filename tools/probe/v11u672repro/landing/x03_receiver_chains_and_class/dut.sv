package pk;
  typedef struct { int q [$]; string s; } st_t;
  function automatic logic f(input int v []);
    return v.size[2];
  endfunction
endpackage
class C;
  int q [$];
  function logic g();
    return this.q.size[0];
  endfunction
  function logic h();
    return q.size[1];
  endfunction
endclass
module top(output logic o, output logic [1:0] p);
  pk::st_t st;
  C c;
  initial begin
    o = st.q.size[0];
    p = st.s.len[1:0];
  end
endmodule
