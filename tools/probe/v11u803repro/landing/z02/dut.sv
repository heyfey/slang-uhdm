`define QSEL(Q, I) Q``.q[I]
`define QSIZE(Q) Q``.q.size()
`define PUSH(Q, V) Q``.q.push_back(V)
`define FIELD(T, N) T N``_f
`define GET(N) get_``N()
class box;
  int q[$];
  `FIELD(int, cnt);
  function int get_cnt(); return cnt_f; endfunction
  function int total(box other);
    int s = 0;
    for (int i = 0; i < `QSIZE(other); i++) s += `QSEL(other, i);
    if (`QSIZE(this) > 0) s += `QSEL(this, 0) + `GET(cnt);
    return s;
  endfunction
  task add(int v); `PUSH(this, v); cnt_f = `QSIZE(this); endtask
endclass
module y02;
  box b = new;
  initial begin b.add(1); $display("%0d", b.total(b)); end
endmodule
